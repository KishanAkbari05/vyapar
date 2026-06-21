import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../../business/domain/usecases/business_usecases.dart';
import '../../../../core/usecase/usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../business/data/repositories/business_repository_impl.dart';
import '../../../party/presentation/controllers/customer_controller.dart';

class ProfileBusinessModel {
  final String id;
  final String name;
  final String role;
  final bool isActive;

  ProfileBusinessModel({
    required this.id,
    required this.name,
    required this.role,
    this.isActive = false,
  });
}

class PartnerModel {
  final String name;
  final String phone;

  PartnerModel({required this.name, required this.phone});
}

class ProfileController extends GetxController {
  late final GetCurrentUserUseCase _getCurrentUserUseCase;
  late final GetUserBusinessesUseCase _getBusinessesUseCase;

  final RxString userName = "Kishan Akbari".obs;
  final RxString userPhone = "+91 98765 43210".obs;

  final RxList<ProfileBusinessModel> businesses = <ProfileBusinessModel>[
    ProfileBusinessModel(id: "B001", name: "Shree Prabhanand Imitation", role: "Partner / Owner", isActive: true),
    ProfileBusinessModel(id: "B002", name: "Novexa Enterprise", role: "Partner", isActive: false),
    ProfileBusinessModel(id: "B003", name: "Apex Tech Labs", role: "Partner", isActive: false),
  ].obs;

  final RxList<PartnerModel> currentPartners = <PartnerModel>[
    PartnerModel(name: "Dhananjay", phone: "+91 99099 12345"),
    PartnerModel(name: "Harshita", phone: "+91 99099 67890"),
  ].obs;

  final TextEditingController partnerNameController = TextEditingController();
  final TextEditingController partnerPhoneController = TextEditingController();
  final TextEditingController partnerPasswordController = TextEditingController();

  ProfileController() {
    final authRepo = AuthRepositoryImpl();
    final businessRepo = BusinessRepositoryImpl();

    _getCurrentUserUseCase = GetCurrentUserUseCase(authRepo);
    _getBusinessesUseCase = GetUserBusinessesUseCase(businessRepo);
  }

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    try {
      final user = await _getCurrentUserUseCase(NoParams());
      if (user != null) {
        userName.value = user.name;
        userPhone.value = user.mobileNumber;

        final userBiz = await _getBusinessesUseCase(user.userId);
        if (userBiz.isNotEmpty) {
          final String activeBizId = Get.isRegistered<CustomerController>()
              ? Get.find<CustomerController>().businessId.value
              : 'BIZ001';
          businesses.assignAll(userBiz.map((b) => ProfileBusinessModel(
            id: b.businessId,
            name: b.businessName,
            role: "Partner / Owner",
            isActive: b.businessId == activeBizId,
          )).toList());
        }
      }
    } catch (e) {
      // Keep static defaults if fallback fails
    }
  }

  void switchActiveBusiness(String id) {
    for (var i = 0; i < businesses.length; i++) {
      businesses[i] = ProfileBusinessModel(
        id: businesses[i].id,
        name: businesses[i].name,
        role: businesses[i].role,
        isActive: businesses[i].id == id,
      );
    }
    
    if (Get.isRegistered<CustomerController>()) {
      final customerController = Get.find<CustomerController>();
      customerController.businessId.value = id;
      final targetBiz = businesses.firstWhereOrNull((b) => b.id == id);
      if (targetBiz != null) {
        customerController.businessName.value = targetBiz.name;
      }
      customerController.loadCustomers();
      customerController.loadUserBusinesses();
    }
  }

  void addPartner() {
    final name = partnerNameController.text.trim();
    final phone = partnerPhoneController.text.trim();
    final password = partnerPasswordController.text.trim();

    if (name.isEmpty || phone.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Missing Fields",
        "Please complete all fields to successfully add a partner.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff0F172A),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    currentPartners.add(PartnerModel(name: name, phone: phone));

    partnerNameController.clear();
    partnerPhoneController.clear();
    partnerPasswordController.clear();

    Get.back();

    Get.snackbar(
      "Partner Assigned",
      "$name has been successfully added with shared account permissions.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff0F766E),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void removePartner(PartnerModel partner) {
    currentPartners.remove(partner);
    Get.snackbar(
      "Access Revoked",
      "${partner.name} has been removed from this business record layer.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff1E293B),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
