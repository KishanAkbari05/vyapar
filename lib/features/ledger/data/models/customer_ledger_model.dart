import 'ledger_entry_model.dart';
import '../../../party/data/models/party_model.dart';

class CustomerLedger {
  final String partyId; // Added for reference
  final String customerName;
  final String createdBy;
  final List<LedgerEntry> entries;
  final PartyModel? originalParty; // Reference to original party

  CustomerLedger({
    required this.partyId,
    required this.customerName,
    required this.createdBy,
    required this.entries,
    this.originalParty,
  });

  factory CustomerLedger.fromParty(PartyModel party, List<LedgerEntry> entries) {
    return CustomerLedger(
      partyId: party.partyId,
      customerName: party.partyName,
      createdBy: party.createdByUserId,
      entries: entries,
      originalParty: party,
    );
  }

  // Calculate sum of 'get' and 'got' entries
  double get totalGot => entries
      .where((e) => e.type == 'got')
      .fold(0.0, (sum, item) => sum + item.amount);

  double get totalGet => entries
      .where((e) => e.type == 'get')
      .fold(0.0, (sum, item) => sum + item.amount);

  // Net Balance
  double get netBalance => totalGot - totalGet;
}
