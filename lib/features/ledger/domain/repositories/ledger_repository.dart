import '../entities/amount_entry_entity.dart';
import '../entities/attachment_entity.dart';
import '../../data/models/customer_ledger_model.dart';

abstract class LedgerRepository {
  Future<CustomerLedger> getLedgerForParty(String businessId, String partyId);
  Future<bool> addLedgerEntry({
    required String businessId,
    required String partyId,
    required String entryType,
    required double amount,
    required String notes,
    required String createdBy,
    List<AttachmentEntity> attachments = const [],
  });
  Future<bool> deleteLedgerEntry(String entryId);
}
