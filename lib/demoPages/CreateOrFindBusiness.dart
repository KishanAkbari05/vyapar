import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DiscoveredBusinessModel {
  final String id;
  final String name;
  final String activePartners;

  DiscoveredBusinessModel({
    required this.id,
    required this.name,
    required this.activePartners,
  });
}

class BusinessGatewayController extends GetxController {
  // Tab State Management (0 = Create, 1 = Find)
  final RxInt activeTabIndex = 0.obs;

  // Create Tab Form Controllers
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessDescController = TextEditingController();

  // Find Tab Verification State Workflow
  // 0 = Phone Input, 1 = OTP Verification, 2 = Business Selection List
  final RxInt findWorkflowStep = 0.obs;

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  // Mock Discovered Businesses Layer
  final RxList<DiscoveredBusinessModel> discoveredBusinesses = <DiscoveredBusinessModel>[
    DiscoveredBusinessModel(id: "B_MS01", name: "Shree Prabhanand Imitation", activePartners: "3 Active Partners"),
    DiscoveredBusinessModel(id: "B_MS02", name: "Novexa Enterprise", activePartners: "2 Active Partners"),
    DiscoveredBusinessModel(id: "B_MS03", name: "Radhe Sales Corp", activePartners: "5 Active Partners"),
  ].obs;

  void handleCreateBusiness() {
    final name = businessNameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar(
        "Required Field",
        "Please specify a valid Business Name to construct a workspace ledger.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff0F172A),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    Get.snackbar(
      "Workspace Initialized",
      "$name has been successfully generated.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff0F766E),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
    businessNameController.clear();
    businessDescController.clear();
  }

  void triggerOtpRequest() {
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
    // Advance securely to OTP state phase
    findWorkflowStep.value = 1;
  }

  void verifyOtpToken() {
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
    // On success, load discovered businesses list view
    findWorkflowStep.value = 2;
  }

  void resetFindWorkflow() {
    findWorkflowStep.value = 0;
    phoneController.clear();
    otpController.clear();
  }
}

class BusinessGatewayScreen extends StatelessWidget {
  BusinessGatewayScreen({super.key});

  final BusinessGatewayController controller = Get.put(BusinessGatewayController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF0F4F8), // Soft canvas backdrop
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// 1. APPLICATION LOGO EMBLEM
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xff0F766E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.token_outlined, color: Colors.white, size: 24),
                  ),
                  const SizedBox(height: 24),

                  /// 2. CENTRAL FORM CARD SEGMENT CONTAINER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xff0F172A).withOpacity(0.04),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        )
                      ],
                      border: Border.all(color: const Color(0xffE2E8F0)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// MODERN TOGGLE SEGMENT OVERLAY
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xffF1F5F9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Obx(() => Row(
                            children: [
                              _buildTabItem("Create", 0),
                              _buildTabItem("Find", 1),
                            ],
                          )),
                        ),

                        const SizedBox(height: 24),

                        /// REACTIVE INTERCHANGEABLE WORKSPACE PANEL
                        Obx(() => controller.activeTabIndex.value == 0
                            ? _buildCreateBusinessPanel()
                            : _buildFindBusinessPanel()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// SUB-COMPONENT: ANIMATED TAB SWITCH BUTTONS
  Widget _buildTabItem(String title, int index) {
    final bool isSelected = controller.activeTabIndex.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          controller.activeTabIndex.value = index;
          controller.resetFindWorkflow();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: isSelected ? [
              BoxShadow(
                color: const Color(0xff0F172A).withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: isSelected ? const Color(0xff0F766E) : const Color(0xff64748B),
            ),
          ),
        ),
      ),
    );
  }

  /// VIEW LAYOUT PANEL: CREATE BUSINESS MODE
  Widget _buildCreateBusinessPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Create Business",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
        ),
        const SizedBox(height: 4),
        const Text(
          "Initialize a centralized business workspace ledger context loop.",
          style: TextStyle(color: Color(0xff64748B), fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
        ),
        const SizedBox(height: 20),

        _buildInputField(controller.businessNameController, "Business Identity Name", Icons.business_rounded, false),
        _buildInputField(controller.businessDescController, "Description / Branch Code (Optional)", Icons.notes_rounded, false),

        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          height: 46,
          child: ElevatedButton(
            onPressed: () => controller.handleCreateBusiness(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff0F766E),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Launch Workspace", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          ),
        ),
      ],
    );
  }

  /// VIEW LAYOUT PANEL: FIND & OPT-IN WORKSPACE MODE
  Widget _buildFindBusinessPanel() {
    return Obx(() {
      switch (controller.findWorkflowStep.value) {

      /// STEP A: PHONE INPUT SUBMISSION LAYER
        case 0:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Find Workspace",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
              ),
              const SizedBox(height: 4),
              const Text(
                "Enter your registered mobile phone number tracking ecosystem code.",
                style: TextStyle(color: Color(0xff64748B), fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
              ),
              const SizedBox(height: 20),

              _buildInputField(controller.phoneController, "Registered Mobile Number", Icons.phone_android_rounded, true),

              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => controller.triggerOtpRequest(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0F766E),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Request OTP Token", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                ),
              ),
            ],
          );

      /// STEP B: Secure OTP VERIFICATION GRID
        case 1:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => controller.findWorkflowStep.value = 0,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: Color(0xff64748B)),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Verify Security OTP",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "A strict evaluation digit pass token was wired onto: ${controller.phoneController.text}",
                style: const TextStyle(color: Color(0xff64748B), fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
              ),
              const SizedBox(height: 20),

              _buildInputField(controller.otpController, "Enter 4-Digit OTP", Icons.lock_clock_outlined, true),

              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => controller.verifyOtpToken(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0F766E),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Validate & Process", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                ),
              ),
            ],
          );

      /// STEP C: MULTI-TENANT DIRECTORY SELECTION
        case 2:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Connected Units located",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
              ),
              const SizedBox(height: 4),
              const Text(
                "Select an identity matrix segment path below to directly load dashboard parameters.",
                style: TextStyle(color: Color(0xff64748B), fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
              ),
              const SizedBox(height: 16),

              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 220),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.discoveredBusinesses.length,
                  itemBuilder: (context, index) {
                    final targetBiz = controller.discoveredBusinesses[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xffF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xffE2E8F0)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                        title: Text(
                          targetBiz.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff0F172A)),
                        ),
                        subtitle: Text(
                          targetBiz.activePartners,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xff94A3B8)),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Color(0xff64748B)),
                        onTap: () {
                          // Connect context mapping hook routing logic executes cleanly onto application core here
                        },
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => controller.resetFindWorkflow(),
                  child: const Text(
                    "Query Alternative Identity",
                    style: TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ),
              )
            ],
          );
        default:
          return const SizedBox.shrink();
      }
    });
  }

  /// REUSABLE INPUT COMPONENT
  Widget _buildInputField(TextEditingController textController, String hintText, IconData icon, bool isNumeric) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: textController,
        keyboardType: isNumeric ? TextInputType.phone : TextInputType.text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xff94A3B8), fontWeight: FontWeight.w500, fontSize: 13),
          prefixIcon: Icon(icon, size: 18, color: const Color(0xff64748B)),
          filled: true,
          fillColor: const Color(0xffF8FAFC),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xffE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: const Color(0xff0F766E), width: 1.5),
          ),
        ),
      ),
    );
  }
}