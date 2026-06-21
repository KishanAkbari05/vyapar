import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/party_usecases.dart';
import '../../../business/domain/usecases/business_usecases.dart';
import '../../../business/domain/entities/business_entity.dart';
import '../../data/models/party_model.dart';
import '../../../auth/data/repositories/auth_repository_impl.dart';
import '../../data/repositories/party_repository_impl.dart';
import '../../../business/data/repositories/business_repository_impl.dart';
import '../../../../core/database/in_memory_database.dart';

class CustomerController extends GetxController {
  String get activeUserId {
    final activeUser = InMemoryDatabase.instance.users.firstWhereOrNull((u) => u['is_active'] == true);
    return activeUser != null ? activeUser['user_id'] : 'USR001';
  }
  // UseCases initialized with repositories
  late final GetPartiesUseCase _getPartiesUseCase;
  late final AddPartyUseCase _addPartyUseCase;
  late final EditPartyUseCase _editPartyUseCase;
  late final DeletePartyUseCase _deletePartyUseCase;
  late final UpdateBusinessNameUseCase _updateBusinessNameUseCase;
  late final GetUserBusinessesUseCase _getUserBusinessesUseCase;
  late final CreateBusinessUseCase _createBusinessUseCase;

  final RxString businessId = "BIZ001".obs;
  final RxString businessName = "Novexa Enterprise".obs;
  final RxString searchQuery = "".obs;
  final RxString currentPartyType = "Customer".obs;

  final TextEditingController customerController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();

  final RxList<PartyModel> _allCustomers = <PartyModel>[].obs;
  final RxList<BusinessEntity> userBusinesses = <BusinessEntity>[].obs;

  CustomerController() {
    // Inject dependencies
    final partyRepo = PartyRepositoryImpl();
    final bizRepo = BusinessRepositoryImpl();
    
    _getPartiesUseCase = GetPartiesUseCase(partyRepo);
    _addPartyUseCase = AddPartyUseCase(partyRepo);
    _editPartyUseCase = EditPartyUseCase(partyRepo);
    _deletePartyUseCase = DeletePartyUseCase(partyRepo);
    _updateBusinessNameUseCase = UpdateBusinessNameUseCase(bizRepo);
    _getUserBusinessesUseCase = GetUserBusinessesUseCase(bizRepo);
    _createBusinessUseCase = CreateBusinessUseCase(bizRepo);
  }

  @override
  void onInit() {
    super.onInit();
    loadCustomers();
    loadUserBusinesses();
  }

  Future<void> loadCustomers() async {
    try {
      final parties = await _getPartiesUseCase(GetPartiesParams(
        businessId: businessId.value,
        partyType: currentPartyType.value,
      ));
      _allCustomers.assignAll(parties.map((p) => p as PartyModel));
    } catch (e) {
      Get.snackbar("Error", "Failed to load ${currentPartyType.value}s: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  List<PartyModel> get filteredCustomers {
    if (searchQuery.isEmpty) {
      return _allCustomers;
    }
    return _allCustomers
        .where((customer) =>
            customer.partyName.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }

  int get totalCustomerCount => _allCustomers.length;

  Future<void> addCustomer() async {
    final name = customerController.text.trim();
    if (name.isEmpty) return;

    try {
      final newParty = await _addPartyUseCase(AddPartyParams(
        businessId: businessId.value,
        partyType: currentPartyType.value,
        partyName: name,
        mobileNumber: '',
        email: '',
        address: '',
        gstNumber: '',
        openingBalance: 0.0,
        notes: '',
        createdBy: activeUserId,
      ));
      
      _allCustomers.insert(0, newParty as PartyModel);
      customerController.clear();
      Get.back();
    } catch (e) {
      Get.snackbar("Error", "Failed to add ${currentPartyType.value}: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> editCustomer(PartyModel oldCustomer, String newName) async {
    if (newName.trim().isEmpty) return;
    
    try {
      final updatedParty = await _editPartyUseCase(EditPartyParams(
        partyId: oldCustomer.partyId,
        newName: newName.trim(),
      ));
      
      int index = _allCustomers.indexOf(oldCustomer);
      if (index != -1) {
        _allCustomers[index] = updatedParty as PartyModel;
      }
      customerController.clear();
      Get.back();
    } catch (e) {
      Get.snackbar("Error", "Failed to update customer: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> loadUserBusinesses() async {
    try {
      final bizList = await _getUserBusinessesUseCase(activeUserId);
      userBusinesses.assignAll(bizList);
    } catch (e) {
      Get.snackbar("Error", "Failed to load businesses: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> switchBusiness(String newBusinessId, String newBusinessName) async {
    businessId.value = newBusinessId;
    businessName.value = newBusinessName;
    await loadCustomers();
  }

  Future<void> createNewBusiness(String name) async {
    if (name.trim().isEmpty) return;
    try {
      final newBiz = await _createBusinessUseCase(CreateBusinessParams(
        userId: activeUserId,
        businessName: name.trim(),
        businessType: 'Retail',
        mobileNumber: '',
        email: '',
        address: '',
        gstNumber: '',
      ));
      
      await loadUserBusinesses();
      await switchBusiness(newBiz.businessId, newBiz.businessName);
      Get.snackbar(
        "Business Created",
        "${newBiz.businessName} has been created and loaded.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff0F766E),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to create business: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> updateBusinessName(String targetBusinessId, String newName) async {
    if (newName.trim().isEmpty) return;
    
    try {
      final success = await _updateBusinessNameUseCase(UpdateBusinessNameParams(
        businessId: targetBusinessId,
        newName: newName.trim(),
      ));
      
      if (success) {
        if (targetBusinessId == businessId.value) {
          businessName.value = newName.trim();
        }
        await loadUserBusinesses();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update business: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> deleteCustomer(PartyModel customer) async {
    try {
      final success = await _deletePartyUseCase(customer.partyId);
      if (success) {
        _allCustomers.remove(customer);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to delete customer: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  String getRelativeTimeString(DateTime? date) {
    final safeDate = date ?? DateTime.now();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final aDate = DateTime(safeDate.year, safeDate.month, safeDate.day);

    if (aDate == today) {
      return "Today";
    } else if (aDate == yesterday) {
      return "Yesterday";
    } else {
      final dayStr = safeDate.day.toString().padLeft(2, '0');
      final monthStr = safeDate.month.toString().padLeft(2, '0');
      return "$dayStr/$monthStr/${safeDate.year}";
    }
  }

  String getCreatorName(String createdBy) {
    if (createdBy == activeUserId) {
      final activeUser = InMemoryDatabase.instance.users.firstWhereOrNull((u) => u['user_id'] == activeUserId);
      return activeUser != null ? activeUser['name'] : 'Owner';
    }
    // Check if createdBy matches a user in database
    final dbUser = InMemoryDatabase.instance.users.firstWhereOrNull((u) => u['user_id'] == createdBy);
    if (dbUser != null) {
      return dbUser['name'];
    }
    return createdBy;
  }
}
