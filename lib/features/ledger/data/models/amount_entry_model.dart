import '../../domain/entities/amount_entry_entity.dart';

class AmountEntryModel extends AmountEntryEntity {
  AmountEntryModel({
    required super.entryId,
    required super.businessId,
    required super.partyId,
    super.sessionId,
    required super.entryType,
    required super.amount,
    required super.entryDate,
    required super.notes,
    required super.isDeleted,
    required super.createdByUserId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AmountEntryModel.fromJson(Map<String, dynamic> json) {
    final dbType = json['entry_type']?.toString().toUpperCase();
    final mappedEntryType = dbType == 'YOU_GIVE' ? 'get' : 'got';

    return AmountEntryModel(
      entryId: json['entry_id']?.toString() ?? '',
      businessId: json['business_id']?.toString() ?? '',
      partyId: json['party_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString(),
      entryType: mappedEntryType,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      entryDate: json['entry_date'] is DateTime
          ? json['entry_date'] as DateTime
          : DateTime.parse(json['entry_date'] as String),
      notes: json['notes'] as String? ?? '',
      isDeleted: (json['is_deleted'] is bool)
          ? json['is_deleted'] as bool
          : (json['is_deleted'] == 1 || json['is_deleted'] == 'true' || json['is_deleted'] == true),
      createdByUserId: json['created_by_user_id']?.toString() ?? json['created_by']?.toString() ?? '',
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
      'entry_id': entryId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': sessionId,
      'entry_type': entryType == 'get' ? 'YOU_GIVE' : 'YOU_GET',
      'amount': amount,
      'entry_date': entryDate.toIso8601String(),
      'notes': notes,
      'is_deleted': isDeleted ? 1 : 0,
      'created_by_user_id': createdByUserId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
