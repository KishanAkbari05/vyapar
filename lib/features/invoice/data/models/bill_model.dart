import '../../domain/entities/bill_entity.dart';

class BillModel extends BillEntity {
  BillModel({
    required super.billId,
    required super.businessId,
    required super.partyId,
    super.sessionId,
    required super.billNumber,
    required super.billDate,
    required super.billType,
    required super.totalAmount,
    required super.notes,
    required super.isDeleted,
    required super.createdByUserId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory BillModel.fromJson(Map<String, dynamic> json) {
    final dbType = json['bill_type']?.toString().toUpperCase() ?? 'SALE';
    final mappedBillType = (dbType == 'PURCHASE') ? 'PURCHASE' : 'GST';

    return BillModel(
      billId: json['bill_id']?.toString() ?? '',
      businessId: json['business_id']?.toString() ?? '',
      partyId: json['party_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString(),
      billNumber: json['bill_number'] as String? ?? '',
      billDate: json['bill_date'] is DateTime
          ? json['bill_date'] as DateTime
          : DateTime.parse(json['bill_date'] as String),
      billType: mappedBillType,
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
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
      'bill_id': billId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': sessionId,
      'bill_number': billNumber,
      'bill_date': billDate.toIso8601String(),
      'bill_type': (billType == 'PURCHASE' || billType == 'Purchase') ? 'PURCHASE' : 'SALE',
      'total_amount': totalAmount,
      'notes': notes,
      'is_deleted': isDeleted ? 1 : 0,
      'created_by_user_id': createdByUserId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
