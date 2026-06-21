import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../../core/widgets/navigation_drawer.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      drawer: const AppDrawer(activeItem: DrawerActiveItem.profile),
      body: Obx(() {
        final initials = controller.userName.value.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();
        
        return Column(
          children: [
            // Top Hero Banner with blue theme gradient, menu button, and bubble effect
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 50, 16, 24),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xff1E40AF), Color(0xff3B82F6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Header Row
                      Row(
                        children: [
                          Builder(
                            builder: (context) => InkWell(
                              onTap: () => Scaffold.of(context).openDrawer(),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                                ),
                                child: const Icon(Icons.menu_rounded, color: Colors.white, size: 22),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            "Account Profile",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // User Info Card (Glassmorphic)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
                        ),
                        child: Row(
                          children: [
                            // Initials Avatar
                            Container(
                              height: 54,
                              width: 54,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  initials,
                                  style: const TextStyle(
                                    color: Color(0xff1E40AF),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Name and Mobile
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.userName.value,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    controller.userPhone.value,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.75),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // User Tag
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                "Owner",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -25,
                  top: -25,
                  child: CircleAvatar(radius: 60, backgroundColor: Colors.white.withOpacity(0.05)),
                ),
                Positioned(
                  left: -35,
                  bottom: 10,
                  child: CircleAvatar(radius: 50, backgroundColor: Colors.white.withOpacity(0.04)),
                ),
              ],
            ),
            
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- MY JOINED BUSINESSES ---
                    const Text(
                      "MY JOINED BUSINESSES",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Color(0xff64748B),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.businesses.length,
                      itemBuilder: (context, index) {
                        final biz = controller.businesses[index];
                        final isBizActive = biz.isActive;
                        
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xff0F172A).withOpacity(0.02),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: isBizActive ? const Color(0xffBFDBFE) : const Color(0xffF1F5F9),
                              width: 1.2,
                            ),
                          ),
                          child: InkWell(
                            onTap: () => controller.switchActiveBusiness(biz.id),
                            borderRadius: BorderRadius.circular(16),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  // Business Icon
                                  Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: isBizActive ? const Color(0xffEFF6FF) : const Color(0xffF1F5F9),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.business_rounded,
                                      color: isBizActive ? const Color(0xff2563EB) : const Color(0xff64748B),
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  // Business details
                                  Expanded(
                                    child: Text(
                                      biz.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff1E293B),
                                      ),
                                    ),
                                  ),
                                  // Active Indicator
                                  if (isBizActive)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffECFDF5),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: const Color(0xffA7F3D0)),
                                      ),
                                      child: const Text(
                                        "Active",
                                        style: TextStyle(
                                          color: Color(0xff059669),
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    
                    // --- BUSINESS PARTNERS ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "BUSINESS PARTNERS",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Color(0xff64748B),
                            letterSpacing: 0.8,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => _showAddPartnerDialog(),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            minimumSize: Size.zero,
                            backgroundColor: const Color(0xffEFF6FF),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          icon: const Icon(Icons.person_add_alt_1_rounded, size: 14, color: Color(0xff2563EB)),
                          label: const Text(
                            "Add Partner",
                            style: TextStyle(
                              color: Color(0xff2563EB),
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff0F172A).withOpacity(0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          )
                        ],
                        border: Border.all(color: const Color(0xffF1F5F9)),
                      ),
                      child: controller.currentPartners.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(24.0),
                              child: Center(
                                child: Text(
                                  "No linked partners detected in this workspace context.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xff94A3B8),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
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
                                final partnerInitials = partner.name.isNotEmpty ? partner.name[0].toUpperCase() : "?";
                                
                                return ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                  leading: Container(
                                    height: 36,
                                    width: 36,
                                    decoration: const BoxDecoration(
                                      color: Color(0xffF1F5F9),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        partnerInitials,
                                        style: const TextStyle(
                                          color: Color(0xff475569),
                                          fontWeight: FontWeight.w800,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    partner.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xff1E293B),
                                    ),
                                  ),
                                  subtitle: Text(
                                    partner.phone,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff64748B),
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete_outline_rounded, color: Color(0xffEF4444), size: 18),
                                    onPressed: () => controller.removePartner(partner),
                                    style: IconButton.styleFrom(
                                      backgroundColor: const Color(0xffFEF2F2),
                                      padding: const EdgeInsets.all(6),
                                      minimumSize: Size.zero,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 24),
                    
                    // --- APPLICATION SETTINGS ---
                    const Text(
                      "APPLICATION PREFERENCES",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Color(0xff64748B),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff0F172A).withOpacity(0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          )
                        ],
                        border: Border.all(color: const Color(0xffF1F5F9)),
                      ),
                      child: Column(
                        children: [
                          _buildSettingsTile(Icons.shield_outlined, "Security Parameters", "Access logs & authentication settings"),
                          const Divider(color: Color(0xffF1F5F9), height: 0, thickness: 1),
                          _buildSettingsTile(Icons.tune_rounded, "Global Preferences", "Localization & format settings"),
                          const Divider(color: Color(0xffF1F5F9), height: 0, thickness: 1),
                          _buildSettingsTile(Icons.info_outline_rounded, "System Version Space", "Version 1.0.4 - Premium Build"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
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
      title: Text(
        title,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff1E293B)),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xff94A3B8)),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Color(0xffCBD5E1)),
      onTap: () {},
    );
  }

  void _showAddPartnerDialog() {
    Get.dialog(
      Builder(
        builder: (context) {
          return Dialog(
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 16),
            backgroundColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Link Business Partner",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xff0F172A),
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Partners share identical administrative priority rights across this active business. Role permissions are equal.",
                    style: TextStyle(
                      color: Color(0xff64748B),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildDialogTextField(controller.partnerNameController, "Partner's Full Name", Icons.person_outline_rounded, false),
                  _buildDialogTextField(controller.partnerPhoneController, "Mobile Account Number", Icons.phone_android_rounded, true),
                  _buildDialogTextField(controller.partnerPasswordController, "Secure Access Password", Icons.lock_outline_rounded, false, isPassword: true),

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
                            child: const Text(
                              "Cancel",
                              style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 13),
                            ),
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
                              backgroundColor: const Color(0xff2563EB),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text(
                              "Add Partner",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                            ),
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
            borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.2),
          ),
        ),
      ),
    );
  }
}