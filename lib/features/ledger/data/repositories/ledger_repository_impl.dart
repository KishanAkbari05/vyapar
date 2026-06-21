import '../../../../core/database/in_memory_database.dart';
import '../../domain/entities/amount_entry_entity.dart';
import '../../domain/entities/attachment_entity.dart';
import '../../domain/repositories/ledger_repository.dart';
import '../models/amount_entry_model.dart';
import '../models/attachment_model.dart';
import '../models/ledger_entry_model.dart';
import '../models/customer_ledger_model.dart';
import '../../../party/data/models/party_model.dart';

class LedgerRepositoryImpl implements LedgerRepository {
  final InMemoryDatabase _db = InMemoryDatabase.instance;

  @override
  Future<CustomerLedger> getLedgerForParty(String businessId, String partyId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Find the party
    final partyMap = _db.parties.firstWhere(
      (p) => p['party_id'] == partyId && p['business_id'] == businessId && p['is_deleted'] != true,
      orElse: () => throw Exception("Party not found"),
    );
    final party = PartyModel.fromJson(partyMap);

    // Fetch entries
    final entriesList = _db.amountEntries
        .where((e) => e['party_id'] == partyId && e['business_id'] == businessId && e['is_deleted'] != true)
        .map((e) => AmountEntryModel.fromJson(e))
        .toList();

    // Fetch attachments
    final attachmentsList = _db.attachments
        .where((a) => a['party_id'] == partyId && a['business_id'] == businessId && a['is_deleted'] != true)
        .map((a) => AttachmentModel.fromJson(a))
        .toList();

    // Map each entry to a LedgerEntry
    final ledgerEntries = entriesList.map((entry) {
      // Find attachments associated with this entry
      List<AttachmentModel> entryAtts = [];
      
      // Match by amount_entry_id first
      entryAtts = attachmentsList.where((a) => a.amountEntryId == entry.entryId).toList();
      
      if (entryAtts.isEmpty) {
        if (entry.entryId == 'ENT001') {
          entryAtts = attachmentsList.where((a) => a.attachmentId == 'ATT002').toList();
        } else if (entry.entryId == 'ENT002') {
          entryAtts = attachmentsList.where((a) => a.attachmentId == 'ATT001').toList();
        } else if (entry.entryId == 'ENT004') {
          entryAtts = attachmentsList.where((a) => a.attachmentId == 'ATT003').toList();
        } else {
          // For new entries, grab any attachment uploaded close to the entry date (within 5 seconds)
          entryAtts = attachmentsList.where((a) {
            final diff = a.uploadedAt.difference(entry.entryDate).abs().inSeconds;
            return diff < 5;
          }).toList();
        }
      }

      return LedgerEntry.fromModels(entry, entryAtts);
    }).toList();

    // Sort entries descending by date (so newest are first/last depending on list structure)
    ledgerEntries.sort((a, b) => b.date.compareTo(a.date));

    return CustomerLedger.fromParty(party, ledgerEntries);
  }

  @override
  Future<bool> addLedgerEntry({
    required String businessId,
    required String partyId,
    required String entryType,
    required double amount,
    required String notes,
    required String createdBy,
    List<AttachmentEntity> attachments = const [],
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final newEntryId = 'ENT${(_db.amountEntries.length + 1).toString().padLeft(3, '0')}';
    final now = DateTime.now();
    
    // Add amount entry
    _db.amountEntries.add({
      'entry_id': newEntryId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': null,
      'entry_type': entryType == 'get' ? 'YOU_GIVE' : 'YOU_GET',
      'amount': amount,
      'entry_date': now,
      'notes': notes,
      'is_deleted': false,
      'created_by_user_id': createdBy,
      'created_at': now,
      'updated_at': now,
    });
    
    // Add attachments
    for (var att in attachments) {
      final newAttId = 'ATT${(_db.attachments.length + 1).toString().padLeft(3, '0')}';
      _db.attachments.add({
        'attachment_id': newAttId,
        'business_id': businessId,
        'party_id': partyId,
        'session_id': null,
        'bill_id': null,
        'amount_entry_id': newEntryId,
        'file_name': att.fileName,
        'file_url': att.fileUrl,
        'file_type': att.fileType.toUpperCase(),
        'file_size': att.fileSize,
        'is_deleted': false,
        'uploaded_by_user_id': createdBy,
        'uploaded_at': now,
      });
    }
    
    // Recalculate party current balance
    _recalculatePartyBalance(businessId, partyId);
    
    return true;
  }

  @override
  Future<bool> deleteLedgerEntry(String entryId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    int index = _db.amountEntries.indexWhere((e) => e['entry_id'] == entryId);
    if (index != -1) {
      final entry = _db.amountEntries[index];
      final String partyId = entry['party_id'] as String;
      final String businessId = entry['business_id'] as String;
      
      // Soft-delete the amount entry
      _db.amountEntries[index]['is_deleted'] = true;
      
      // Also soft-delete attachments associated with this entry
      final DateTime entryDate = entry['entry_date'] is DateTime 
          ? entry['entry_date'] as DateTime 
          : DateTime.parse(entry['entry_date'] as String);
          
      for (int i = 0; i < _db.attachments.length; i++) {
        final a = _db.attachments[i];
        final DateTime uploadedAt = a['uploaded_at'] is DateTime 
            ? a['uploaded_at'] as DateTime 
            : DateTime.parse(a['uploaded_at'] as String);
            
        final isMatchByEntryId = a['amount_entry_id'] == entryId;
        final isMatchByTime = a['party_id'] == partyId && 
                              a['business_id'] == businessId && 
                              uploadedAt.difference(entryDate).abs().inSeconds < 5;
                              
        if (isMatchByEntryId || isMatchByTime) {
          _db.attachments[i]['is_deleted'] = true;
        }
      }
      
      _recalculatePartyBalance(businessId, partyId);
      return true;
    }
    return false;
  }
  
  void _recalculatePartyBalance(String businessId, String partyId) {
    double totalGot = 0.0;
    double totalGet = 0.0;
    
    for (var entry in _db.amountEntries) {
      if (entry['party_id'] == partyId && entry['business_id'] == businessId && entry['is_deleted'] != true) {
        final double amt = (entry['amount'] as num).toDouble();
        final dbType = entry['entry_type']?.toString().toUpperCase();
        if (dbType == 'YOU_GET' || entry['entry_type'] == 'got') {
          totalGot += amt;
        } else if (dbType == 'YOU_GIVE' || entry['entry_type'] == 'get') {
          totalGet += amt;
        }
      }
    }
    
    int partyIndex = _db.parties.indexWhere((p) => p['party_id'] == partyId && p['business_id'] == businessId);
    if (partyIndex != -1) {
      _db.parties[partyIndex]['current_balance'] = totalGot - totalGet;
      _db.parties.refresh();
    }
  }
}
