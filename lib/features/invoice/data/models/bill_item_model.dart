import '../../domain/entities/bill_item_entity.dart';

class BillItemModel extends BillItemEntity {
  BillItemModel({
    required super.billItemId,
    required super.billId,
    required super.itemName,
    required super.quantity,
    required super.rate,
    required super.amount,
    required super.createdAt,
  });

  factory BillItemModel.fromJson(Map<String, dynamic> json) {
    return BillItemModel(
      billItemId: json['bill_item_id'] as String,
      billId: json['bill_id'] as String? ?? '',
      itemName: json['item_name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['created_at'] is DateTime
          ? json['created_at'] as DateTime
          : DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bill_item_id': billItemId,
      'bill_id': billId,
      'item_name': itemName,
      'quantity': quantity,
      'rate': rate,
      'amount': amount,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
