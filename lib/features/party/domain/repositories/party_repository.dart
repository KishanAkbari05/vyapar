import '../entities/party_entity.dart';

abstract class PartyRepository {
  Future<List<PartyEntity>> getParties(String businessId, {String? partyType});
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
  });
  Future<PartyEntity> editParty(String partyId, String newName);
  Future<bool> deleteParty(String partyId);
}
