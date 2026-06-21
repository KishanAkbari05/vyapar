import '../../domain/entities/business_member_entity.dart';

class BusinessMemberModel extends BusinessMemberEntity {
  BusinessMemberModel({
    required super.businessMemberId,
    required super.businessId,
    required super.userId,
    required super.mobileNumber,
    required super.addedByUserId,
    required super.isActive,
    required super.isDeleted,
    required super.createdAt,
    required super.updatedAt,
  });

  factory BusinessMemberModel.fromJson(Map<String, dynamic> json) {
    return BusinessMemberModel(
      businessMemberId: json['business_member_id']?.toString() ?? json['member_id']?.toString() ?? '',
      businessId: json['business_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      mobileNumber: json['mobile_number'] as String? ?? '',
      addedByUserId: json['added_by_user_id']?.toString() ?? json['user_id']?.toString() ?? '',
      isActive: (json['is_active'] is bool)
          ? json['is_active'] as bool
          : (json['is_active'] == 1 || json['is_active'] == 'true' || json['is_active'] == true),
      isDeleted: (json['is_deleted'] is bool)
          ? json['is_deleted'] as bool
          : (json['is_deleted'] == 1 || json['is_deleted'] == 'true' || json['is_deleted'] == true),
      createdAt: json['created_at'] is DateTime
          ? json['created_at'] as DateTime
          : json['joined_at'] is DateTime
              ? json['joined_at'] as DateTime
              : DateTime.parse(json['created_at'] ?? json['joined_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: json['updated_at'] is DateTime
          ? json['updated_at'] as DateTime
          : DateTime.parse(json['updated_at'] ?? json['created_at'] ?? json['joined_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'business_member_id': businessMemberId,
      'business_id': businessId,
      'user_id': userId,
      'mobile_number': mobileNumber,
      'added_by_user_id': addedByUserId,
      'is_active': isActive ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
