class PartyEntity {
  final String partyId;
  final String businessId;
  final String partyType; // 'Customer' or 'Supplier'
  final String partyName;
  final String mobileNumber;
  final String address;
  final double currentBalance;
  final String notes;
  final bool isDeleted;
  final String createdByUserId;
  final String? updatedByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;

  PartyEntity({
    required this.partyId,
    required this.businessId,
    required this.partyType,
    required this.partyName,
    required this.mobileNumber,
    required this.address,
    required this.currentBalance,
    required this.notes,
    required this.isDeleted,
    required this.createdByUserId,
    this.updatedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });
}
