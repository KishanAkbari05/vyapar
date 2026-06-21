import '../../domain/entities/business_entity.dart';

class BusinessModel extends BusinessEntity {
  BusinessModel({
    required super.businessId,
    required super.businessName,
    super.description,
    required super.isActive,
    required super.isDeleted,
    required super.createdByUserId,
    super.updatedByUserId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      businessId: json['business_id']?.toString() ?? '',
      businessName: json['business_name'] as String? ?? '',
      description: json['description'] as String?,
      isActive: (json['is_active'] is bool)
          ? json['is_active'] as bool
          : (json['is_active'] == 1 || json['is_active'] == 'true' || json['is_active'] == true),
      isDeleted: (json['is_deleted'] is bool)
          ? json['is_deleted'] as bool
          : (json['is_deleted'] == 1 || json['is_deleted'] == 'true' || json['is_deleted'] == true),
      createdByUserId: json['created_by_user_id']?.toString() ?? json['created_by']?.toString() ?? '',
      updatedByUserId: json['updated_by_user_id']?.toString(),
      createdAt: json['created_at'] is DateTime
          ? json['created_at'] as DateTime
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] is DateTime
          ? json['updated_at'] as DateTime
          : DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'business_id': businessId,
      'business_name': businessName,
      'description': description,
      'is_active': isActive ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_by_user_id': createdByUserId,
      'updated_by_user_id': updatedByUserId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
