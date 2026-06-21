import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/ledger_usecases.dart';
import '../../../party/domain/usecases/party_usecases.dart';
import '../../data/models/customer_ledger_model.dart';
import '../../data/models/ledger_entry_model.dart';
import '../../domain/entities/attachment_entity.dart';
import '../../../party/data/models/party_model.dart';
import '../../data/repositories/ledger_repository_impl.dart';
import '../../../party/data/repositories/party_repository_impl.dart';
import '../../../party/presentation/controllers/customer_controller.dart';

class TransactionController extends GetxController {
  late final GetPartiesUseCase _getPartiesUseCase;
  late final GetLedgerForPartyUseCase _getLedgerUseCase;
  late final AddLedgerEntryUseCase _addLedgerEntryUseCase;
  late final DeleteLedgerEntryUseCase _deleteLedgerEntryUseCase;

  var startDate = Rxn<DateTime>();
  var endDate = Rxn<DateTime>();
  var searchQuery = ''.obs;
  var typeFilter = 'all'.obs;

  var selectedTransactionType = 'got'.obs;
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  final partnerController = TextEditingController();
  var modeSelection = 'Cash'.obs;

  var hasImageUploaded = true.obs;
  var hasPdfUploaded = false.obs;

  var customerList = <CustomerLedger>[].obs;
  final RxBool isLoading = false.obs;
  final RxString currentPartyType = 'Customer'.obs;

  TransactionController() {
    final ledgerRepo = LedgerRepositoryImpl();
    final partyRepo = PartyRepositoryImpl();

    _getPartiesUseCase = GetPartiesUseCase(partyRepo);
    _getLedgerUseCase = GetLedgerForPartyUseCase(ledgerRepo);
    _addLedgerEntryUseCase = AddLedgerEntryUseCase(ledgerRepo);
    _deleteLedgerEntryUseCase = DeleteLedgerEntryUseCase(ledgerRepo);
  }

  @override
  void onInit() {
    super.onInit();
    loadAllLedgers();
  }

  String get activeBusinessId {
    if (Get.isRegistered<CustomerController>()) {
      return Get.find<CustomerController>().businessId.value;
    }
    return 'BIZ001';
  }

  Future<void> loadAllLedgers() async {
    isLoading.value = true;
    try {
      final String activeBizId = activeBusinessId;
      // 1. Get all parties matching current party type
      final parties = await _getPartiesUseCase(GetPartiesParams(
        businessId: activeBizId,
        partyType: currentPartyType.value,
      ));
      
      // 2. Fetch ledger for each party
      final List<CustomerLedger> ledgers = [];
      for (var party in parties) {
        final ledger = await _getLedgerUseCase(GetLedgerForPartyParams(
          businessId: activeBizId,
          partyId: party.partyId,
        ));
        ledgers.add(ledger);
      }
      customerList.assignAll(ledgers);
    } catch (e) {
      Get.snackbar("Error", "Failed to load transactions: $e", snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  double get totalYouGot => customerList.fold(
      0.0,
      (sum, c) =>
          sum +
          c.entries.where((e) => e.type == 'got').fold(0.0, (s, item) => s + item.amount));

  double get totalYouGet => customerList.fold(
      0.0,
      (sum, c) =>
          sum +
          c.entries.where((e) => e.type == 'get').fold(0.0, (s, item) => s + item.amount));

  List<CustomerLedger> get filteredCustomers {
    return customerList.where((customer) {
      final String query = searchQuery.value.toLowerCase();
      return query.isEmpty || customer.customerName.toLowerCase().contains(query);
    }).toList();
  }

  void toggleTypeFilter(String type) =>
      typeFilter.value = typeFilter.value == type ? 'all' : type;

  void clearFilters() {
    startDate.value = null;
    endDate.value = null;
    typeFilter.value = 'all';
  }

  Future<void> addEntryToCustomer(CustomerLedger customer) async {
    if (amountController.text.isEmpty) return;
    
    final double amount = double.tryParse(amountController.text) ?? 0.0;
    final String desc = descriptionController.text.trim();
    final String partner = partnerController.text.isEmpty ? 'USR001' : partnerController.text.trim();
    final String paymentMode = modeSelection.value;
    final String activeBizId = activeBusinessId;
    
    // Create mock attachments if uploaded flags are set
    final List<AttachmentEntity> attachments = [];
    if (hasImageUploaded.value) {
      attachments.add(AttachmentEntity(
        attachmentId: '',
        businessId: activeBizId,
        fileName: 'receipt_image.jpg',
        fileUrl: 'https://via.placeholder.com/150',
        fileType: 'image',
        fileSize: 1024,
        isDeleted: false,
        uploadedByUserId: 'USR001',
        uploadedAt: DateTime.now(),
      ));
    }
    if (hasPdfUploaded.value) {
      attachments.add(AttachmentEntity(
        attachmentId: '',
        businessId: activeBizId,
        fileName: 'invoice_document.pdf',
        fileUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        fileType: 'pdf',
        fileSize: 2048,
        isDeleted: false,
        uploadedByUserId: 'USR001',
        uploadedAt: DateTime.now(),
      ));
    }

    try {
      final success = await _addLedgerEntryUseCase(AddLedgerEntryParams(
        businessId: activeBizId,
        partyId: customer.partyId,
        entryType: selectedTransactionType.value,
        amount: amount,
        notes: desc.isEmpty ? "$paymentMode transaction" : "$paymentMode - $desc",
        createdBy: partner,
        attachments: attachments,
      ));
      
      if (success) {
        // Reload ledgers to refresh the list
        await loadAllLedgers();
        
        amountController.clear();
        descriptionController.clear();
        partnerController.clear();
        modeSelection.value = 'Cash';
        Get.back();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to add transaction: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> deleteTransaction(CustomerLedger customer, LedgerEntry entry) async {
    try {
      final success = await _deleteLedgerEntryUseCase(entry.id);
      if (success) {
        await loadAllLedgers();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to delete transaction: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }
}
