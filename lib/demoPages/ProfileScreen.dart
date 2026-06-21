import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BusinessModel {
  final String id;
  final String name;
  final String role;
  final bool isActive;

  BusinessModel({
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
  final RxString userName = "Kishan Akbari".obs;
  final RxString userPhone = "+91 98765 43210".obs;

  final RxList<BusinessModel> businesses = <BusinessModel>[
    BusinessModel(id: "B001", name: "Shree Prabhanand Imitation", role: "Partner / Owner", isActive: true),
    BusinessModel(id: "B002", name: "Novexa Enterprise", role: "Partner", isActive: false),
    BusinessModel(id: "B003", name: "Apex Tech Labs", role: "Partner", isActive: false),
  ].obs;

  final RxList<PartnerModel> currentPartners = <PartnerModel>[
    PartnerModel(name: "Dhananjay", phone: "+91 99099 12345"),
    PartnerModel(name: "Harshita", phone: "+91 99099 67890"),
  ].obs;

  final TextEditingController partnerNameController = TextEditingController();
  final TextEditingController partnerPhoneController = TextEditingController();
  final TextEditingController partnerPasswordController = TextEditingController();

  void switchActiveBusiness(String id) {
    for (var i = 0; i < businesses.length; i++) {
      businesses[i] = BusinessModel(
        id: businesses[i].id,
        name: businesses[i].name,
        role: businesses[i].role,
        isActive: businesses[i].id == id,
      );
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

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xffF0F4F8),
    appBar: AppBar(
    title: const Text(
    "Account Profile",
    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xff0F172A), letterSpacing: -0.3),
    ),
    backgroundColor: Colors.white,
    foregroundColor: const Color(0xff0F172A),
    elevation: 0,
    centerTitle: true,
    ),
    body: SingleChildScrollView(
    physics: const BouncingScrollPhysics(),
    child: Column(
    children: [
    /// CLEAN DIVIDER TO REPLACE THE CONVENTIONAL APPBAR BORDER PROPERTY
    Container(height: 1, width: double.infinity, color: const Color(0xffE2E8F0)),

    Padding(
    padding: const EdgeInsets.all(14.0),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    /// 1. PREMIUM USER HERO PROFILE WIDGET
    Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
    BoxShadow(
    color: const Color(0xff0F172A).withOpacity(0.02),
    blurRadius: 10,
    offset: const Offset(0, 4),
    ),
    ],
    ),
    child: Row(
    children: [
    Container(
    height: 52,
    width: 52,
    decoration: const BoxDecoration(
    gradient: LinearGradient(
    colors: [Color(0xff0F766E), Color(0xff115E59)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    shape: BoxShape.circle,
    ),
    child: const Center(
    child: Icon(Icons.badge_outlined, color: Colors.white, size: 22),
    ),
    ),
    const SizedBox(width: 14),
    Expanded(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Obx(() => Text(
    controller.userName.value,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.2),
    )),
    const SizedBox(height: 3),
    Obx(() => Text(
    controller.userPhone.value,
    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xff64748B)),
    )),
    ],
    ),
    ),
    ],
    ),
    ),

    const SizedBox(height: 24),

    /// 2. MULTI-TENANT BUSINESS SELECTOR AREA
    const Padding(
    padding: EdgeInsets.only(left: 2),
    child: Text(
    "YOUR MANAGED BUSINESSES",
    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xff64748B), letterSpacing: 0.6),
    ),
    ),
    const SizedBox(height: 10),
    SizedBox(
    height: 94,
    child: Obx(() => ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: controller.businesses.length,
    physics: const BouncingScrollPhysics(),
    itemBuilder: (context, index) {
    final biz = controller.businesses[index];
    return GestureDetector(
    onTap: () => controller.switchActiveBusiness(biz.id),
    child: Container(
    width: 215,
    margin: const EdgeInsets.only(right: 12, bottom: 6),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
    gradient: biz.isActive ? const LinearGradient(
    colors: [Color(0xff064E3B), Color(0xff0F766E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ) : null,
    color: biz.isActive ? null : Colors.white,
    borderRadius: BorderRadius.circular(14),
    boxShadow: [
    BoxShadow(
    color: biz.isActive
    ? const Color(0xff064E3B).withOpacity(0.15)
        : const Color(0xff0F172A).withOpacity(0.01),
    blurRadius: 8,
    offset: const Offset(0, 4),
    )
    ],
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Text(
    biz.name,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: biz.isActive ? Colors.white : const Color(0xff0F172A),
    letterSpacing: -0.1,
    ),
    ),
    const SizedBox(height: 4),
    Text(
    biz.role.toUpperCase(),
    style: TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: biz.isActive ? Colors.white70 : const Color(0xff94A3B8),
    letterSpacing: 0.3,
    ),
    ),
    ],
    ),
    ),
    );
    },
    )),
    ),

    const SizedBox(height: 20),

    /// 3. SHARED PRIORITY PARTNERS DIRECTORY LIST
    Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    const Padding(
    padding: EdgeInsets.only(left: 2),
    child: Text(
    "SHARED CO-PARTNERS",
    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xff64748B), letterSpacing: 0.6),
    ),
    ),
    TextButton.icon(
    onPressed: () => _showAddPartnerDialog(),
    style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
    icon: const Icon(Icons.person_add_alt_1_rounded, size: 14, color: Color(0xff4F46E5)),
    label: const Text(
    "Add Partner",
    style: TextStyle(color: Color(0xff4F46E5), fontWeight: FontWeight.w800, fontSize: 13),
    ),
    ),
    ],
    ),
    const SizedBox(height: 10),

    Obx(() => Container(
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
    BoxShadow(
    color: const Color(0xff0F172A).withOpacity(0.01),
    blurRadius: 10,
    offset: const Offset(0, 4),
    )
    ]
    ),
    child: controller.currentPartners.isEmpty
    ? const Padding(
    padding: EdgeInsets.all(24.0),
    child: Center(
    child: Text(
    "No partner links detected in this operational environment context layout loop.",
    textAlign: TextAlign.center,
    style: TextStyle(color: Color(0xff94A3B8), fontSize: 12, fontWeight: FontWeight.w500),
    ),
    ),
    )
        : ListView.separated(
    shrinkWrap: true,
    padding: EdgeInsets.zero,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: controller.currentPartners.length,
    separatorBuilder: (context, index) => const Divider(color: Color(0xffF1F5F9), height: 0, thickness: 1),
    itemBuilder: (context, index) {
    final partner = controller.currentPartners[index];
    return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    leading: Container(
    height: 36,
    width: 36,
    decoration: const BoxDecoration(color: Color(0xffF1F5F9), shape: BoxShape.circle),
    child: Center(
    child: Text(
    partner.name.isNotEmpty ? partner.name[0].toUpperCase() : "?",
    style: const TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w800, fontSize: 12),
    ),
    ),
    ),
    title: Text(
    partner.name,
    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff1E293B)),
    ),
    subtitle: Text(
    partner.phone,
    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xff64748B)),
    ),
    trailing: Container(
    height: 32,
    width: 32,
    decoration: BoxDecoration(color: const Color(0xffFEF2F2), borderRadius: BorderRadius.circular(8)),
    child: IconButton(
    padding: EdgeInsets.zero,
    icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 16),
    onPressed: () => controller.removePartner(partner),
    ),
    ),
    );
    },
    ),
    )),

    const SizedBox(height: 24),

    /// 4. SYSTEM UTILITIES SETTINGS DRAWER LINK INDEX
    const Padding(
    padding: EdgeInsets.only(left: 2),
    child: Text(
    "APPLICATION PREFERENCES",
    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xff64748B), letterSpacing: 0.6),
    ),
    ),
    const SizedBox(height: 10),
    Container(
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
    children: [
    _buildSettingsTile(Icons.shield_outlined, "Security Parameters", "Access logs credentials"),
    const Divider(color: Color(0xffF1F5F9), height: 0, thickness: 1),
    _buildSettingsTile(Icons.tune_rounded, "Global Preferences", "Localization formatting metrics"),
    const Divider(color: Color(0xffF1F5F9), height: 0, thickness: 1),
    _buildSettingsTile(Icons.info_outline_rounded, "System Architecture Info", "App build telemetry version space"),
    ],
    ),
    ),
    ],
    ),
    ),
    ],
    ),
    ));
  }

  Widget _buildSettingsTile(IconData icon, String title, String subtitle) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(color: const Color(0xffF8FAFC), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 16, color: const Color(0xff475569)),
      ),
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff1E293B))),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xff94A3B8))),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Color(0xffCBD5E1)),
      onTap: () {},
    );
  }

  /// UPGRADED PRO DIALOG SYSTEM WRAPPERS
  void _showAddPartnerDialog() {
    Get.dialog(
      Builder(
          builder: (context) {
            return Dialog(
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.86,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Link Business Partner",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.2),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Partners share identical administrative priority rights across this specific operational profile ecosystem mapping.",
                      style: TextStyle(color: Color(0xff64748B), fontSize: 11, fontWeight: FontWeight.w500, height: 1.4),
                    ),
                    const SizedBox(height: 16),

                    _buildDialogTextField(controller.partnerNameController, "Partner's Full Name", Icons.person_outline_rounded, false),
                    _buildDialogTextField(controller.partnerPhoneController, "Mobile Account Number", Icons.phone_android_rounded, true),
                    _buildDialogTextField(controller.partnerPasswordController, "Secure Access Token Password", Icons.lock_outline_rounded, false, isPassword: true),

                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xffE2E8F0)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 13)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: ElevatedButton(
                              onPressed: () => controller.addPartner(),
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: const Color(0xff0F766E),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text("Add Partner", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }

  Widget _buildDialogTextField(TextEditingController textController, String hintText, IconData icon, bool isNumeric, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: textController,
        keyboardType: isNumeric ? TextInputType.phone : TextInputType.text,
        obscureText: isPassword,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xff94A3B8), fontWeight: FontWeight.w500, fontSize: 12),
          prefixIcon: Icon(icon, size: 16, color: const Color(0xff64748B)),
          filled: true,
          fillColor: const Color(0xffF8FAFC),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xffE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xff0F766E), width: 1.2),
          ),
        ),
      ),
    );
  }
}