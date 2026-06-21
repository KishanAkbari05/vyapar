import '../entities/bill_entity.dart';
import '../entities/bill_item_entity.dart';

abstract class InvoiceRepository {
  Future<List<BillEntity>> getBills(String businessId);
  Future<List<BillItemEntity>> getBillItems(String billId);
  Future<BillEntity> createBill({
    required String businessId,
    required String partyId,
    required String billNumber,
    required String billType,
    required double subtotal,
    required double discountAmount,
    required double taxAmount,
    required double totalAmount,
    required String notes,
    required String createdBy,
    required List<BillItemEntity> items,
  });
}
