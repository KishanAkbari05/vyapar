import '../../../../core/usecase/usecase.dart';
import '../entities/party_entity.dart';
import '../repositories/party_repository.dart';

class GetPartiesParams {
  final String businessId;
  final String? partyType;
  GetPartiesParams({required this.businessId, this.partyType});
}

class GetPartiesUseCase implements UseCase<List<PartyEntity>, GetPartiesParams> {
  final PartyRepository repository;
  GetPartiesUseCase(this.repository);

  @override
  Future<List<PartyEntity>> call(GetPartiesParams params) {
    return repository.getParties(params.businessId, partyType: params.partyType);
  }
}

class AddPartyParams {
  final String businessId;
  final String partyType;
  final String partyName;
  final String mobileNumber;
  final String email;
  final String address;
  final String gstNumber;
  final double openingBalance;
  final String notes;
  final String createdBy;

  AddPartyParams({
    required this.businessId,
    required this.partyType,
    required this.partyName,
    required this.mobileNumber,
    required this.email,
    required this.address,
    required this.gstNumber,
    required this.openingBalance,
    required this.notes,
    required this.createdBy,
  });
}

class AddPartyUseCase implements UseCase<PartyEntity, AddPartyParams> {
  final PartyRepository repository;
  AddPartyUseCase(this.repository);

  @override
  Future<PartyEntity> call(AddPartyParams params) {
    return repository.addParty(
      businessId: params.businessId,
      partyType: params.partyType,
      partyName: params.partyName,
      mobileNumber: params.mobileNumber,
      email: params.email,
      address: params.address,
      gstNumber: params.gstNumber,
      openingBalance: params.openingBalance,
      notes: params.notes,
      createdBy: params.createdBy,
    );
  }
}

class EditPartyParams {
  final String partyId;
  final String newName;
  EditPartyParams({required this.partyId, required this.newName});
}

class EditPartyUseCase implements UseCase<PartyEntity, EditPartyParams> {
  final PartyRepository repository;
  EditPartyUseCase(this.repository);

  @override
  Future<PartyEntity> call(EditPartyParams params) {
    return repository.editParty(params.partyId, params.newName);
  }
}

class DeletePartyUseCase implements UseCase<bool, String> {
  final PartyRepository repository;
  DeletePartyUseCase(this.repository);

  @override
  Future<bool> call(String partyId) {
    return repository.deleteParty(partyId);
  }
}
