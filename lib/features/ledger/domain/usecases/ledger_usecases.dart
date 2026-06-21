import '../../../../core/usecase/usecase.dart';
import '../../data/models/customer_ledger_model.dart';
import '../entities/attachment_entity.dart';
import '../repositories/ledger_repository.dart';

class GetLedgerForPartyParams {
  final String businessId;
  final String partyId;
  GetLedgerForPartyParams({required this.businessId, required this.partyId});
}

class GetLedgerForPartyUseCase implements UseCase<CustomerLedger, GetLedgerForPartyParams> {
  final LedgerRepository repository;
  GetLedgerForPartyUseCase(this.repository);

  @override
  Future<CustomerLedger> call(GetLedgerForPartyParams params) {
    return repository.getLedgerForParty(params.businessId, params.partyId);
  }
}

class AddLedgerEntryParams {
  final String businessId;
  final String partyId;
  final String entryType;
  final double amount;
  final String notes;
  final String createdBy;
  final List<AttachmentEntity> attachments;

  AddLedgerEntryParams({
    required this.businessId,
    required this.partyId,
    required this.entryType,
    required this.amount,
    required this.notes,
    required this.createdBy,
    this.attachments = const [],
  });
}

class AddLedgerEntryUseCase implements UseCase<bool, AddLedgerEntryParams> {
  final LedgerRepository repository;
  AddLedgerEntryUseCase(this.repository);

  @override
  Future<bool> call(AddLedgerEntryParams params) {
    return repository.addLedgerEntry(
      businessId: params.businessId,
      partyId: params.partyId,
      entryType: params.entryType,
      amount: params.amount,
      notes: params.notes,
      createdBy: params.createdBy,
      attachments: params.attachments,
    );
  }
}

class DeleteLedgerEntryUseCase implements UseCase<bool, String> {
  final LedgerRepository repository;
  DeleteLedgerEntryUseCase(this.repository);

  @override
  Future<bool> call(String entryId) {
    return repository.deleteLedgerEntry(entryId);
  }
}
