class BillEntity {
  final String billId;
  final String businessId;
  final String partyId;
  final String? sessionId;
  final String billNumber;
  final DateTime billDate;
  final String billType;
  final double totalAmount;
  final String notes;
  final bool isDeleted;
  final String createdByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;

  BillEntity({
    required this.billId,
    required this.businessId,
    required this.partyId,
    this.sessionId,
    required this.billNumber,
    required this.billDate,
    required this.billType,
    required this.totalAmount,
    required this.notes,
    required this.isDeleted,
    required this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
  });
}
