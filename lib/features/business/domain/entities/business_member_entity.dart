class BusinessMemberEntity {
  final String businessMemberId;
  final String businessId;
  final String userId;
  final String mobileNumber;
  final String addedByUserId;
  final bool isActive;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessMemberEntity({
    required this.businessMemberId,
    required this.businessId,
    required this.userId,
    required this.mobileNumber,
    required this.addedByUserId,
    required this.isActive,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
}
