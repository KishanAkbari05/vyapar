class BusinessEntity {
  final String businessId;
  final String businessName;
  final String? description;
  final bool isActive;
  final bool isDeleted;
  final String createdByUserId;
  final String? updatedByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessEntity({
    required this.businessId,
    required this.businessName,
    this.description,
    required this.isActive,
    required this.isDeleted,
    required this.createdByUserId,
    this.updatedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });
}
