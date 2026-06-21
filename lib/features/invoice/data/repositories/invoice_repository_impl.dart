import 'dart:convert';
import '../../../../core/database/in_memory_database.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/entities/bill_item_entity.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../models/bill_model.dart';
import '../models/bill_item_model.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  final InMemoryDatabase _db = InMemoryDatabase.instance;

  @override
  Future<List<BillEntity>> getBills(String businessId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    return _db.bills
        .where((b) => b['business_id'] == businessId && b['is_deleted'] != true)
        .map((b) => BillModel.fromJson(b))
        .toList();
  }

  @override
  Future<List<BillItemEntity>> getBillItems(String billId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    // First try from in-memory billItems table
    final memItems = _db.billItems.where((bi) => bi['bill_id'] == billId).toList();
    if (memItems.isNotEmpty) {
      return memItems.map((bi) => BillItemModel.fromJson(bi)).toList();
    }

    // Fallback: Check if serialized in bill's notes
    final billIndex = _db.bills.indexWhere((b) => b['bill_id'] == billId);
    if (billIndex != -1) {
      final notesVal = _db.bills[billIndex]['notes']?.toString() ?? '';
      if (notesVal.startsWith('{')) {
        try {
          final decoded = jsonDecode(notesVal);
          if (decoded is Map && decoded.containsKey('items')) {
            final itemsList = decoded['items'] as List;
            int counter = 0;
            return itemsList.map((item) {
              counter++;
              return BillItemModel(
                billItemId: 'BLI_${billId}_$counter',
                billId: billId,
                itemName: item['item_name']?.toString() ?? '',
                quantity: (item['quantity'] as num?)?.toDouble() ?? 0.0,
                rate: (item['rate'] as num?)?.toDouble() ?? 0.0,
                amount: (item['amount'] as num?)?.toDouble() ?? 0.0,
                createdAt: item['created_at'] != null
                    ? (DateTime.tryParse(item['created_at'].toString()) ?? DateTime.now())
                    : DateTime.now(),
              );
            }).toList();
          }
        } catch (_) {}
      }
    }

    return [];
  }

  @override
  Future<BillEntity> createBill({
    required String businessId,
    required String partyId,
    required String billNumber,
    required String billType,
    required double subtotal,
    required double discountAmount,
    required double taxAmount,
    required double totalAmount,
    required String notes,
    required String createdBy,
    required List<BillItemEntity> items,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final newBillId = 'BIL${(_db.bills.length + 1).toString().padLeft(3, '0')}';
    final now = DateTime.now();
    
    // Serialize subtotal, discount, tax, and items in notes JSON for DB schema compatibility
    final serializedNotes = {
      'notes_text': notes,
      'subtotal': subtotal,
      'discount_amount': discountAmount,
      'tax_amount': taxAmount,
      'items': items.map((e) => {
        'item_name': e.itemName,
        'quantity': e.quantity,
        'rate': e.rate,
        'amount': e.amount,
      }).toList(),
    };
    
    final billMap = {
      'bill_id': newBillId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': null,
      'bill_number': billNumber,
      'bill_date': now,
      'bill_type': billType == 'Purchase' ? 'PURCHASE' : 'SALE',
      'total_amount': totalAmount,
      'notes': jsonEncode(serializedNotes),
      'is_deleted': false,
      'created_by_user_id': createdBy,
      'created_at': now,
      'updated_at': now,
    };
    
    _db.bills.add(billMap);
    
    // Add bill items to in-memory db table for UI backwards-compatibility
    for (var item in items) {
      final newItemId = 'BLI${(_db.billItems.length + 1).toString().padLeft(3, '0')}';
      _db.billItems.add({
        'bill_item_id': newItemId,
        'bill_id': newBillId,
        'item_name': item.itemName,
        'quantity': item.quantity,
        'rate': item.rate,
        'amount': item.amount,
        'created_at': now,
      });
    }
    
    // Auto-create ledger entry for the invoice!
    final newEntryId = 'ENT${(_db.amountEntries.length + 1).toString().padLeft(3, '0')}';
    _db.amountEntries.add({
      'entry_id': newEntryId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': null,
      'entry_type': 'YOU_GIVE', // maps to 'get' credit
      'amount': totalAmount,
      'entry_date': now,
      'notes': 'Invoice Bill #$billNumber generated',
      'is_deleted': false,
      'created_by_user_id': createdBy,
      'created_at': now,
      'updated_at': now,
    });
    
    // Recalculate party current balance
    _recalculatePartyBalance(businessId, partyId);
    
    return BillModel.fromJson(billMap);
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
