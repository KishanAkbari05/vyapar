import '../../../../core/usecase/usecase.dart';
import '../entities/bill_entity.dart';
import '../entities/bill_item_entity.dart';
import '../repositories/invoice_repository.dart';

class GetBillsUseCase implements UseCase<List<BillEntity>, String> {
  final InvoiceRepository repository;
  GetBillsUseCase(this.repository);

  @override
  Future<List<BillEntity>> call(String businessId) {
    return repository.getBills(businessId);
  }
}

class GetBillItemsUseCase implements UseCase<List<BillItemEntity>, String> {
  final InvoiceRepository repository;
  GetBillItemsUseCase(this.repository);

  @override
  Future<List<BillItemEntity>> call(String billId) {
    return repository.getBillItems(billId);
  }
}

class CreateBillParams {
  final String businessId;
  final String partyId;
  final String billNumber;
  final String billType;
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double totalAmount;
  final String notes;
  final String createdBy;
  final List<BillItemEntity> items;

  CreateBillParams({
    required this.businessId,
    required this.partyId,
    required this.billNumber,
    required this.billType,
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.totalAmount,
    required this.notes,
    required this.createdBy,
    required this.items,
  });
}

class CreateBillUseCase implements UseCase<BillEntity, CreateBillParams> {
  final InvoiceRepository repository;
  CreateBillUseCase(this.repository);

  @override
  Future<BillEntity> call(CreateBillParams params) {
    return repository.createBill(
      businessId: params.businessId,
      partyId: params.partyId,
      billNumber: params.billNumber,
      billType: params.billType,
      subtotal: params.subtotal,
      discountAmount: params.discountAmount,
      taxAmount: params.taxAmount,
      totalAmount: params.totalAmount,
      notes: params.notes,
      createdBy: params.createdBy,
      items: params.items,
    );
  }
}
