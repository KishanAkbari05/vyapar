import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/discovered_business_model.dart';
import '../../domain/usecases/business_usecases.dart';
import '../../data/repositories/business_repository_impl.dart';
import '../../../auth/domain/usecases/auth_usecases.dart';
import '../../../auth/data/repositories/auth_repository_impl.dart';
import '../../../party/presentation/controllers/customer_controller.dart';
import '../../../party/presentation/pages/dashboard_page.dart';

class BusinessGatewayController extends GetxController {
  late final CreateBusinessUseCase _createBusinessUseCase;
  late final GetDiscoveredBusinessesUseCase _getDiscoveredBusinessesUseCase;
  late final RequestOtpUseCase _requestOtpUseCase;
  late final VerifyOtpUseCase _verifyOtpUseCase;

  // Tab State Management (0 = Create, 1 = Find)
  final RxInt activeTabIndex = 0.obs;

  // Create Tab Form Controllers
  final TextEditingController createNameController = TextEditingController();
  final TextEditingController createPhoneController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessDescController = TextEditingController();

  // Find Tab Verification State Workflow
  // 0 = Phone Input, 1 = OTP Verification, 2 = Business Selection List
  final RxInt findWorkflowStep = 0.obs;

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  // Discovered Businesses Layer
  final RxList<DiscoveredBusinessModel> discoveredBusinesses = <DiscoveredBusinessModel>[].obs;

  BusinessGatewayController() {
    final businessRepo = BusinessRepositoryImpl();
    final authRepo = AuthRepositoryImpl();

    _createBusinessUseCase = CreateBusinessUseCase(businessRepo);
    _getDiscoveredBusinessesUseCase = GetDiscoveredBusinessesUseCase(businessRepo);
    _requestOtpUseCase = RequestOtpUseCase(authRepo);
    _verifyOtpUseCase = VerifyOtpUseCase(authRepo);
  }

  @override
  void onInit() {
    super.onInit();
    // Default discovered businesses fallback
    discoveredBusinesses.assignAll([
      DiscoveredBusinessModel(id: "BIZ001", name: "Novexa Enterprise", activePartners: "3 Active Partners"),
      DiscoveredBusinessModel(id: "BIZ002", name: "Shree Prabhanand Imitation", activePartners: "2 Active Partners"),
    ]);
  }

  Future<void> handleCreateBusiness() async {
    final nameText = createNameController.text.trim();
    final phoneText = createPhoneController.text.trim();
    final bizNameText = businessNameController.text.trim();
    
    if (nameText.isEmpty || phoneText.isEmpty || bizNameText.isEmpty) {
      Get.snackbar(
        "Missing Information",
        "Please fill in Name, Mobile Number, and Business Name.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff0F172A),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    if (phoneText.length < 10) {
      Get.snackbar(
        "Invalid Mobile Number",
        "Please enter a valid 10-digit mobile number.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    try {
      // Call create business UseCase (which handles profile check, login bypass, and membership in repository)
      final biz = await _createBusinessUseCase(CreateBusinessParams(
        userId: '',
        businessName: bizNameText,
        businessType: 'Retail',
        mobileNumber: phoneText,
        email: '',
        address: '',
        gstNumber: '',
        userName: nameText,
        userMobile: phoneText,
      ));

      // Sync to CustomerController
      if (Get.isRegistered<CustomerController>()) {
        final customerController = Get.find<CustomerController>();
        customerController.businessId.value = biz.businessId;
        customerController.businessName.value = biz.businessName;
        customerController.loadCustomers();
        customerController.loadUserBusinesses();
      } else {
        final customerController = Get.put(CustomerController());
        customerController.businessId.value = biz.businessId;
        customerController.businessName.value = biz.businessName;
      }

      Get.snackbar(
        "Workspace Launched",
        "${biz.businessName} has been successfully loaded.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff059669),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );

      createNameController.clear();
      createPhoneController.clear();
      businessNameController.clear();
      businessDescController.clear();

      Get.offAll(() => DashboardScreen());
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> triggerOtpRequest() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty || phone.length < 10) {
      Get.snackbar(
        "Invalid Mobile Number",
        "Please enter a valid 10-digit mobile number.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    try {
      await _requestOtpUseCase(phone);
      findWorkflowStep.value = 1;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> verifyOtpToken() async {
    final otp = otpController.text.trim();
    if (otp.length < 4) {
      Get.snackbar(
        "Verification Failure",
        "The security credential token length is incomplete.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    try {
      final user = await _verifyOtpUseCase(VerifyOtpParams(
        mobileNumber: phoneController.text.trim(),
        otpCode: otp,
      ));
      
      if (user != null) {
        final bizs = await _getDiscoveredBusinessesUseCase(phoneController.text.trim());
        if (bizs.isNotEmpty) {
          discoveredBusinesses.assignAll(bizs.map((b) => DiscoveredBusinessModel(
            id: b.id,
            name: b.name,
            activePartners: b.activePartners,
          )).toList());
        } else {
          discoveredBusinesses.clear();
        }
        findWorkflowStep.value = 2;
      } else {
        Get.snackbar("Error", "Invalid OTP code.");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void handleSelectBusiness(String businessId) {
    if (Get.isRegistered<CustomerController>()) {
      final customerController = Get.find<CustomerController>();
      customerController.businessId.value = businessId;
      final targetBiz = discoveredBusinesses.firstWhereOrNull((b) => b.id == businessId);
      if (targetBiz != null) {
        customerController.businessName.value = targetBiz.name;
      }
      customerController.loadCustomers();
      customerController.loadUserBusinesses();
    } else {
      final customerController = Get.put(CustomerController());
      customerController.businessId.value = businessId;
      final targetBiz = discoveredBusinesses.firstWhereOrNull((b) => b.id == businessId);
      if (targetBiz != null) {
        customerController.businessName.value = targetBiz.name;
      }
    }
    Get.offAll(() => DashboardScreen());
  }

  void resetFindWorkflow() {
    findWorkflowStep.value = 0;
    phoneController.clear();
    otpController.clear();
  }
}
