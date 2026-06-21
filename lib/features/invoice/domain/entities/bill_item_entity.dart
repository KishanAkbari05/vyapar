class BillItemEntity {
  final String billItemId;
  final String billId;
  final String itemName;
  final double quantity;
  final double rate;
  final double amount;
  final DateTime createdAt;

  BillItemEntity({
    required this.billItemId,
    required this.billId,
    required this.itemName,
    required this.quantity,
    required this.rate,
    required this.amount,
    required this.createdAt,
  });
}
