import '../../../../core/database/in_memory_database.dart';
import '../../domain/entities/party_entity.dart';
import '../../domain/repositories/party_repository.dart';
import '../models/party_model.dart';

class PartyRepositoryImpl implements PartyRepository {
  final InMemoryDatabase _db = InMemoryDatabase.instance;

  @override
  Future<List<PartyEntity>> getParties(String businessId, {String? partyType}) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    var query = _db.parties.where((p) => p['business_id'] == businessId && p['is_deleted'] != true);
    if (partyType != null) {
      query = query.where((p) => p['party_type'].toString().toLowerCase() == partyType.toLowerCase());
    }
    
    return query.map((p) => PartyModel.fromJson(p)).toList();
  }

  @override
  Future<PartyEntity> addParty({
    required String businessId,
    required String partyType,
    required String partyName,
    required String mobileNumber,
    required String email,
    required String address,
    required String gstNumber,
    required double openingBalance,
    required String notes,
    required String createdBy,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final newId = 'PTY${(_db.parties.length + 1).toString().padLeft(3, '0')}';
    final now = DateTime.now();
    
    final partyMap = {
      'party_id': newId,
      'business_id': businessId,
      'party_type': partyType,
      'party_name': partyName,
      'mobile_number': mobileNumber,
      'address': address,
      'current_balance': openingBalance,
      'notes': notes,
      'is_deleted': false,
      'created_by_user_id': createdBy,
      'created_at': now,
      'updated_at': now,
    };
    
    _db.parties.add(partyMap);
    return PartyModel.fromJson(partyMap);
  }

  @override
  Future<PartyEntity> editParty(String partyId, String newName) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    int index = _db.parties.indexWhere((p) => p['party_id'] == partyId);
    if (index != -1) {
      _db.parties[index]['party_name'] = newName;
      _db.parties[index]['updated_at'] = DateTime.now();
      _db.parties.refresh();
      return PartyModel.fromJson(_db.parties[index]);
    }
    throw Exception("Party not found");
  }

  @override
  Future<bool> deleteParty(String partyId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    int index = _db.parties.indexWhere((p) => p['party_id'] == partyId);
    if (index != -1) {
      // Soft delete: set is_deleted to true
      _db.parties[index]['is_deleted'] = true;
      _db.parties.refresh();
      return true;
    }
    return false;
  }
}
