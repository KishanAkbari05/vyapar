class AmountEntryEntity {
  final String entryId;
  final String businessId;
  final String partyId;
  final String? sessionId;
  final String entryType; // 'got' or 'get'
  final double amount;
  final DateTime entryDate;
  final String notes;
  final bool isDeleted;
  final String createdByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;

  AmountEntryEntity({
    required this.entryId,
    required this.businessId,
    required this.partyId,
    this.sessionId,
    required this.entryType,
    required this.amount,
    required this.entryDate,
    required this.notes,
    required this.isDeleted,
    required this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
  });
}
