import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/party_model.dart';
import '../controllers/customer_controller.dart';
import '../../../invoice/presentation/pages/invoice_page.dart';
import '../../../../core/widgets/navigation_drawer.dart';
import '../../../business/domain/entities/business_entity.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final CustomerController controller = Get.put(CustomerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      drawer: Obx(() => AppDrawer(
        activeItem: controller.currentPartyType.value == 'Customer'
            ? DrawerActiveItem.customerList
            : DrawerActiveItem.supplierList,
      )),
      body: Column(
        children: [
          /// TOP HERO BANNER AREA WITH BUBBLES
          Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// --- NEW PREMIUM PROFESSIONAL HEADER ---
                    Row(
                      children: [
                        // Left: Elegant Drawer Button
                        Builder(
                          builder: (context) => InkWell(
                            onTap: () => Scaffold.of(context).openDrawer(),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              height: 44,
                              width: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: Colors.white.withOpacity(0.15)),
                              ),
                              child: const Icon(Icons.menu_rounded, color: Colors.white, size: 22),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 16),
                        
                        // Center-to-Right: Business identity section (maximized space)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "ACTIVE WORKSPACE",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.55),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Obx(
                                () => Text(
                                  controller.businessName.value,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Obx(() => Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: 6,
                                    width: 6,
                                    decoration: const BoxDecoration(
                                      color: Color(0xff10B981), // Green active dot
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "${controller.currentPartyType.value} Ledger",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.85),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              )),
                            ],
                          ),
                        ),
                        
                        const SizedBox(width: 14),
                        
                        // Right: Interactive Switcher/Plus Button with matching glass design
                        Builder(
                          builder: (context) => InkWell(
                            onTap: () => _showBusinessManagementPopup(),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              height: 44,
                              width: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: Colors.white.withOpacity(0.15)),
                              ),
                              child: const Icon(
                                Icons.add_business_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: Obx(() => _statCard(
                            icon: Icons.group_rounded,
                            title: "Total ${controller.currentPartyType.value}s",
                            value: controller.totalCustomerCount.toString().padLeft(2, '0'),
                          )),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InkWell(
                            onTap: () => _showAddCustomerDialog(),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.06),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ],
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.person_add_alt_1_rounded, color: Color(0xff2563EB), size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    "Add New",
                                    style: TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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

          /// MAIN WORKSPACE CONTAINER
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Column(
                children: [
                  /// HIGH-END PREMIUM SEARCH BAR
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xff0F172A).withOpacity(0.04),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(color: const Color(0xffE2E8F0)),
                    ),
                    child: TextField(
                      onChanged: (value) => controller.searchQuery.value = value,
                      style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xff1E293B), fontSize: 14),
                      decoration: InputDecoration(
                        hintText: "Search records by name...",
                        hintStyle: const TextStyle(color: Color(0xff94A3B8), fontSize: 14),
                        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xff2563EB), size: 20),
                        suffixIcon: Obx(() => controller.searchQuery.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.cancel_rounded, color: Color(0xff94A3B8), size: 18),
                          onPressed: () {
                            controller.searchQuery.value = "";
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        )
                            : const SizedBox.shrink()),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// SECTION COMPACT COUNTER
                  Row(
                    children: [
                      Obx(() => Text(
                        "${controller.currentPartyType.value}s",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
                      )),
                      const Spacer(),
                      Obx(
                            () => Container(
                          height: 24,
                          width: 24,
                          decoration: const BoxDecoration(
                            color: Color(0xffEFF6FF),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              controller.filteredCustomers.length.toString(),
                              style: const TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// STREAM CUSTOMER RECORDS LIST
                  Expanded(
                    child: Obx(() {
                      final items = controller.filteredCustomers;
                      if (items.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.people_outline_rounded, size: 40, color: const Color(0xff94A3B8).withOpacity(0.5)),
                              const SizedBox(height: 8),
                              const Text("No matches located", style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: items.length,
                        padding: const EdgeInsets.only(bottom: 24),
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          final customer = items[index];
                          final initials = customer.partyName.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();

                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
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
                            child: GestureDetector(
                              onTap: () => Get.to(() => InvoiceScreen(
                                customerName: customer.partyName,
                                businessTitle: controller.businessName.value,
                                partyId: customer.partyId,
                              )),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                child: Row(
                                  children: [
                                    // Leading Initials Container
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: const Color(0xff2563EB).withOpacity(0.08),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Center(
                                        child: Text(
                                          initials,
                                          style: const TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 12),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    
                                    // Title and Subtitle Info Section
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            customer.partyName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xff1E293B), fontSize: 14),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.calendar_today_rounded,
                                                size: 10,
                                                color: Color(0xff94A3B8),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                controller.getRelativeTimeString(customer.createdAt),
                                                style: const TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w500, fontSize: 10),
                                              ),
                                              const SizedBox(width: 6),
                                              Container(
                                                width: 3,
                                                height: 3,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xffCBD5E1),
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Container(
                                                padding: const EdgeInsets.all(1.5),
                                                decoration: const BoxDecoration(
                                                  color: Color(0xffF1F5F9),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.person_rounded,
                                                  size: 9,
                                                  color: Color(0xff64748B),
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              Flexible(
                                                child: Text(
                                                  controller.getCreatorName(customer.createdByUserId),
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w500, fontSize: 10),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    
                                    // Trailing Actions (Vertical Column)
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        InkWell(
                                          onTap: () => _showEditCustomerDialog(customer),
                                          borderRadius: BorderRadius.circular(6),
                                          child: Container(
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                              color: const Color(0xffF1F5F9),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: const Icon(
                                              Icons.edit_rounded,
                                              color: Color(0xff475569),
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        InkWell(
                                          onTap: () => _showDeleteConfirmation(customer),
                                          borderRadius: BorderRadius.circular(6),
                                          child: Container(
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                              color: const Color(0xffFEE2E2),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: const Icon(
                                              Icons.delete_rounded,
                                              color: Color(0xffEF4444),
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          ));
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _statCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// WIDE POPUP DIALOG: EDIT BUSINESS NAME
  void _showBusinessManagementPopup() {
    Get.dialog(
      Builder(
        builder: (context) {
          return Dialog(
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            backgroundColor: Colors.transparent,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: const Color(0xffEFF6FF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.business_center_rounded, color: Color(0xff2563EB), size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "My Workspaces",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.close_rounded, size: 20, color: Color(0xff94A3B8)),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Switch between your active business workspaces or modify their names.",
                    style: TextStyle(color: Color(0xff64748B), fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  
                  Flexible(
                    child: Obx(() {
                      final bizs = controller.userBusinesses;
                      if (bizs.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: bizs.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final biz = bizs[index];
                          final bool isCurrent = biz.businessId == controller.businessId.value;
                          
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: isCurrent ? const Color(0xffEFF6FF) : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isCurrent ? const Color(0xff3B82F6) : const Color(0xffE2E8F0),
                                width: isCurrent ? 1.5 : 1,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              onTap: () {
                                controller.switchBusiness(biz.businessId, biz.businessName);
                                Get.back();
                              },
                              leading: CircleAvatar(
                                radius: 18,
                                backgroundColor: isCurrent ? const Color(0xff2563EB) : const Color(0xffE2E8F0),
                                child: Icon(
                                  Icons.business_rounded,
                                  size: 16,
                                  color: isCurrent ? Colors.white : const Color(0xff64748B),
                                ),
                              ),
                              title: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      biz.businessName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: isCurrent ? const Color(0xff1E40AF) : const Color(0xff1E293B),
                                      ),
                                    ),
                                  ),
                                  if (isCurrent) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xff3B82F6).withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        "Active",
                                        style: TextStyle(
                                          color: Color(0xff2563EB),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ]
                                ],
                              ),
                              subtitle: Text(
                                (biz.description ?? 'Retail').toUpperCase(),
                                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xff94A3B8)),
                              ),
                              trailing: isCurrent
                                  ? IconButton(
                                      icon: const Icon(Icons.edit_rounded, color: Color(0xff2563EB), size: 18),
                                      onPressed: () {
                                        _showRenameBusinessDialog(biz.businessId, biz.businessName);
                                      },
                                    )
                                  : null,
                            ),
                          );
                        },
                      );
                    }),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  InkWell(
                    onTap: () {
                      Get.back();
                      _showCreateNewBusinessDialog();
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xffF8FAFC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xffE2E8F0)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_circle_outline_rounded, color: Color(0xff2563EB), size: 18),
                          SizedBox(width: 8),
                          Text(
                            "Create New Business",
                            style: TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      ),
    );
  }

  void _showRenameBusinessDialog(String targetBusinessId, String currentName) {
    controller.businessNameController.text = currentName;
    Get.dialog(
      Builder(
        builder: (context) {
          return Dialog(
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            backgroundColor: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.88,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Rename Workspace",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Modify the display name of this business workspace.",
                    style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: controller.businessNameController,
                    autofocus: true,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                    decoration: InputDecoration(
                      hintText: "Enter workspace name...",
                      prefixIcon: const Icon(Icons.business_rounded, size: 20, color: Color(0xff64748B)),
                      filled: true,
                      fillColor: const Color(0xffF8FAFC),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xffE2E8F0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: OutlinedButton(
                            onPressed: () => Get.back(),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xffE2E8F0)),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: ElevatedButton(
                            onPressed: () {
                              controller.updateBusinessName(targetBusinessId, controller.businessNameController.text);
                              Get.back();
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: const Color(0xff2563EB),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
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

  void _showCreateNewBusinessDialog() {
    final TextEditingController newBusinessController = TextEditingController();
    Get.dialog(
      Builder(
        builder: (context) {
          return Dialog(
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            backgroundColor: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.88,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xffEFF6FF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.add_business_rounded, color: Color(0xff2563EB), size: 18),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "New Business",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Initialize a new business workspace to manage ledgers.",
                    style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: newBusinessController,
                    autofocus: true,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                    decoration: InputDecoration(
                      hintText: "e.g., Radhe Sales Corp",
                      prefixIcon: const Icon(Icons.business_center_outlined, color: Color(0xff64748B), size: 20),
                      filled: true,
                      fillColor: const Color(0xffF8FAFC),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xffE2E8F0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: OutlinedButton(
                            onPressed: () => Get.back(),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xffE2E8F0)),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: ElevatedButton(
                            onPressed: () {
                              controller.createNewBusiness(newBusinessController.text);
                              Get.back();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff2563EB),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            child: const Text("Create", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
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

  /// WIDE POPUP DIALOG: REGISTER NEW CUSTOMER
  void _showAddCustomerDialog() {
    controller.customerController.clear();

    Get.dialog(
      Builder(
          builder: (context) {
            return Dialog(
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.88,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xffEFF6FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.person_add_alt_1_rounded, color: Color(0xff2563EB), size: 18),
                        ),
                        const SizedBox(width: 12),
                        Obx(() => Text(
                          "Register ${controller.currentPartyType.value}",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
                        )),
                      ],
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: controller.customerController,
                      autofocus: true,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                      decoration: InputDecoration(
                        hintText: "e.g., Apex Tech Solutions",
                        hintStyle: const TextStyle(color: Color(0xff94A3B8), fontWeight: FontWeight.w500, fontSize: 14),
                        prefixIcon: const Icon(Icons.business_center_outlined, color: Color(0xff64748B), size: 20),
                        filled: true,
                        fillColor: const Color(0xffF8FAFC),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xffE2E8F0)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 46,
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xffE2E8F0)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 46,
                            child: ElevatedButton(
                              onPressed: () => controller.addCustomer(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff2563EB),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 16),
                                  SizedBox(width: 6),
                                  Text("Add", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                                ],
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

  /// WIDE POPUP DIALOG: EDIT CUSTOMER
  void _showEditCustomerDialog(PartyModel customer) {
    controller.customerController.text = customer.partyName;

    Get.dialog(
      Builder(
          builder: (context) {
            return Dialog(
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.88,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(
                        "Modify ${controller.currentPartyType.value} Name",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3)
                    )),
                    const SizedBox(height: 16),
                    TextField(
                      controller: controller.customerController,
                      autofocus: true,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xffF8FAFC),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xffE2E8F0))
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5)
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 46,
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xffE2E8F0)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 46,
                            child: ElevatedButton(
                              onPressed: () => controller.editCustomer(customer, controller.customerController.text),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff2563EB),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 0
                              ),
                              child: const Text("Apply Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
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

  void _showDeleteConfirmation(PartyModel customer) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: const BoxDecoration(
                  color: Color(0xffFEF2F2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 28),
              ),
              const SizedBox(height: 16),
              Obx(() => Text(
                "Delete ${controller.currentPartyType.value} Profile?",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
              )),
              const SizedBox(height: 8),
              Text(
                "Are you sure you want to remove '${customer.partyName}'? This process cannot be undone.",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xff64748B), fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xffE2E8F0)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          controller.deleteCustomer(customer);
                          Get.back();
                          Get.snackbar(
                            "${controller.currentPartyType.value} deleted",
                            "${customer.partyName} was removed.",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: const Color(0xff1E293B),
                            colorText: Colors.white,
                            margin: const EdgeInsets.all(16),
                            borderRadius: 12,
                            duration: const Duration(seconds: 2),
                            icon: const Padding(
                              padding: EdgeInsets.only(left: 12.0),
                              child: Icon(Icons.delete_outline_rounded, color: Color(0xff94A3B8), size: 20),
                            ),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            mainButton: TextButton(
                              onPressed: () {
                                if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
                              },
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                              ),
                              child: const Text(
                                "Dismiss",
                                style: TextStyle(
                                  color: Color(0xff94A3B8),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            shouldIconPulse: false,
                            dismissDirection: DismissDirection.horizontal,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text(
                          "Yes, Delete",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
