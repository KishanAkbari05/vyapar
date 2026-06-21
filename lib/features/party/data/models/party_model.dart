import '../../domain/entities/party_entity.dart';

class PartyModel extends PartyEntity {
  PartyModel({
    required super.partyId,
    required super.businessId,
    required super.partyType,
    required super.partyName,
    required super.mobileNumber,
    required super.address,
    required super.currentBalance,
    required super.notes,
    required super.isDeleted,
    required super.createdByUserId,
    super.updatedByUserId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory PartyModel.fromJson(Map<String, dynamic> json) {
    final dbPartyType = json['party_type']?.toString().toUpperCase();
    final mappedPartyType = dbPartyType == 'SUPPLIER' ? 'Supplier' : 'Customer';

    return PartyModel(
      partyId: json['party_id']?.toString() ?? '',
      businessId: json['business_id']?.toString() ?? '',
      partyType: mappedPartyType,
      partyName: json['party_name'] as String? ?? '',
      mobileNumber: json['mobile_number'] as String? ?? '',
      address: json['address'] as String? ?? '',
      currentBalance: (json['current_balance'] as num?)?.toDouble() ?? 0.0,
      notes: json['notes'] as String? ?? '',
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
      'party_id': partyId,
      'business_id': businessId,
      'party_type': partyType.toUpperCase(),
      'party_name': partyName,
      'mobile_number': mobileNumber,
      'address': address,
      'current_balance': currentBalance,
      'notes': notes,
      'is_deleted': isDeleted ? 1 : 0,
      'created_by_user_id': createdByUserId,
      'updated_by_user_id': updatedByUserId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
