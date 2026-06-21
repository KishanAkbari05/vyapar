import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/transaction_controller.dart';
import '../../data/models/customer_ledger_model.dart';
import '../../data/models/ledger_entry_model.dart';
import 'party_entry_list_page.dart';
import '../../../../core/widgets/navigation_drawer.dart';
import '../../../party/presentation/controllers/customer_controller.dart';

// --- MAIN MASTER DASHBOARD VIEW ---
class TransactionPage extends StatelessWidget {
  final controller = Get.put(TransactionController());
  TransactionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      drawer: Obx(() => AppDrawer(
        activeItem: controller.currentPartyType.value == 'Customer'
            ? DrawerActiveItem.customerLedger
            : DrawerActiveItem.supplierLedger,
      )),
      body: Column(
        children: [
          // Top Hero Banner with blue theme gradient, drawer button, and bubble effect
          Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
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
                    Row(
                      children: [
                        // Drawer Button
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
                        // Title
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "WORKSPACE LEDGER",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.55),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Obx(() => Text(
                                '${controller.currentPartyType.value} Ledger',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildSummaryCard(),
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
          
          Expanded(
            child: Column(
              children: [
                _buildDateFilterRow(context),
                _buildSearchReportRow(),
                _buildBadgeFilterRow(),
                const SizedBox(height: 5),
                Expanded(child: _buildCustomerEntriesList()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Obx(() => Row(
      children: [
        // YOU GOT Card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOU GOT',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withOpacity(0.65),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₹${controller.totalYouGot.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF34D399),
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF34D399).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_downward_rounded,
                    size: 14,
                    color: Color(0xFF34D399),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // YOU GIVE Card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOU GIVE',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withOpacity(0.65),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₹${controller.totalYouGet.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFFF87171),
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF87171).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_upward_rounded,
                    size: 14,
                    color: Color(0xFFF87171),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildDateFilterRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Obx(() {
        final startTxt = controller.startDate.value == null ? 'Start Date' : DateFormat('dd MMM yyyy').format(controller.startDate.value!);
        final endTxt = controller.endDate.value == null ? 'End Date' : DateFormat('dd MMM yyyy').format(controller.endDate.value!);
        final hasFilter = controller.startDate.value != null || controller.endDate.value != null;

        return Row(
          children: [
            Expanded(
              child: _datePickerTile(context, label: startTxt, isActive: controller.startDate.value != null, onTap: () async {
                DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
                if (picked != null) controller.startDate.value = picked;
              }),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _datePickerTile(context, label: endTxt, isActive: controller.endDate.value != null, onTap: () async {
                DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
                if (picked != null) controller.endDate.value = picked;
              }),
            ),
            if (hasFilter) ...[
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.refresh_rounded, color: Color(0xFF64748B), size: 18),
                onPressed: controller.clearFilters,
                style: IconButton.styleFrom(backgroundColor: const Color(0xFFF1F5F9), minimumSize: const Size(40, 40)),
              )
            ]
          ],
        );
      }),
    );
  }

  Widget _datePickerTile(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xffEFF6FF) : const Color(0xffF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? const Color(0xffBFDBFE) : const Color(0xffE2E8F0),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_month_outlined,
              size: 16,
              color: isActive ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isActive ? const Color(0xff1E40AF) : const Color(0xff475569),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 14,
              color: isActive ? const Color(0xff2563EB).withOpacity(0.5) : const Color(0xff94A3B8),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchReportRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xffF1F5F9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xffE2E8F0)),
              ),
              child: TextField(
                onChanged: (val) => controller.searchQuery.value = val,
                style: const TextStyle(fontSize: 14, color: Color(0xFF1E293B), fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: 'Search ledger ${controller.currentPartyType.value.toLowerCase()}s...',
                  hintStyle: const TextStyle(color: Color(0xff94A3B8), fontSize: 13),
                  prefixIcon: const Icon(Icons.search_rounded, color: Color(0xff64748B), size: 18),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 11),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: const Color(0xff2563EB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.analytics_outlined, color: Colors.white, size: 18),
          )
        ],
      ),
    );
  }

  Widget _buildBadgeFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Obx(() {
        final activeFilter = controller.typeFilter.value;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _filterBadge(
                  label: 'All',
                  isActive: activeFilter == 'all',
                  activeBg: const Color(0xffEFF6FF),
                  activeBorder: const Color(0xffBFDBFE),
                  activeText: const Color(0xff1E40AF),
                  dotColor: const Color(0xff2563EB),
                  onTap: () => controller.typeFilter.value = 'all',
                ),
                const SizedBox(width: 8),
                _filterBadge(
                  label: 'You Got',
                  isActive: activeFilter == 'got',
                  activeBg: const Color(0xFFECFDF5),
                  activeBorder: const Color(0xFFA7F3D0),
                  activeText: const Color(0xFF065F46),
                  dotColor: const Color(0xFF059669),
                  onTap: () => controller.toggleTypeFilter('got'),
                ),
                const SizedBox(width: 8),
                _filterBadge(
                  label: 'You Give',
                  isActive: activeFilter == 'get',
                  activeBg: const Color(0xFFFEF2F2),
                  activeBorder: const Color(0xFFFECACA),
                  activeText: const Color(0xFF991B1B),
                  dotColor: const Color(0xFFDC2626),
                  onTap: () => controller.toggleTypeFilter('get'),
                ),
              ],
            ),
            
            // Total Entry count with light background
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xffEFF6FF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xffDBEAFE), width: 1),
              ),
              child: Text(
                '${controller.filteredCustomers.length}',
                style: const TextStyle(
                  color: Color(0xff1E40AF),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _filterBadge({
    required String label,
    required bool isActive,
    required Color activeBg,
    required Color activeBorder,
    required Color activeText,
    required Color dotColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? activeBg : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? activeBorder : const Color(0xFFE2E8F0),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: isActive ? 7 : 5,
              height: isActive ? 7 : 5,
              decoration: BoxDecoration(
                color: isActive ? dotColor : const Color(0xFF94A3B8),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isActive ? activeText : const Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerEntriesList() {
    final customerController = Get.find<CustomerController>();

    return Obx(() {
      final list = controller.filteredCustomers;
      if (list.isEmpty) {
        return Center(
          child: Obx(() => Text(
            'No ${controller.currentPartyType.value.toLowerCase()} profiles discovered.',
            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13, fontWeight: FontWeight.w500),
          )),
        );
      }

      return ListView.builder(
        itemCount: list.length,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemBuilder: (context, index) {
          final item = list[index];
          final finalAmount = item.netBalance;
          final isBalanceGot = finalAmount >= 0;
          final stateColor = isBalanceGot ? const Color(0xFF10B981) : const Color(0xFFEF4444);
          
          final initials = item.customerName.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();
          final createdAt = item.originalParty?.createdAt ?? DateTime.now();
          final dateStr = DateFormat('dd MMM yyyy').format(createdAt);
          final createdByName = customerController.getCreatorName(item.createdBy);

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
              border: Border.all(color: const Color(0xffF1F5F9)),
            ),
            child: InkWell(
              onTap: () => Get.to(() => PartyEntryListPage(customer: item)),
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                            item.customerName,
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
                                dateStr,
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
                                  createdByName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w500, fontSize: 10),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    
                    // Trailing Balance Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '₹${finalAmount.abs().toStringAsFixed(2)}',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: stateColor, letterSpacing: -0.3),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isBalanceGot ? 'Net Inbound' : 'Net Pending',
                          style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.w600),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'customer_detail_page.dart'; // Import your second page file here
//
// // --- DATA MODELS ---
// class LedgerEntry {
//   String type; // 'got' or 'get'
//   double amount;
//   DateTime date;
//   String desc;
//   String partnerName;
//   String paymentMode;
//   bool hasImage;
//   bool hasPdf;
//
//   LedgerEntry({
//     required this.type,
//     required this.amount,
//     required this.date,
//     required this.desc,
//     required this.partnerName,
//     this.paymentMode = 'Cash',
//     this.hasImage = false,
//     this.hasPdf = false,
//   });
// }
//
// class CustomerLedger {
//   String customerName;
//   String createdBy;
//   var entries = <LedgerEntry>[].obs;
//
//   CustomerLedger({
//     required this.customerName,
//     required this.createdBy,
//     List<LedgerEntry>? initialEntries,
//   }) {
//     if (initialEntries != null) {
//       entries.assignAll(initialEntries);
//     }
//   }
//
//   double get finalAmount {
//     double totalGot = entries.where((e) => e.type == 'got').fold(0.0, (sum, item) => sum + item.amount);
//     double totalGet = entries.where((e) => e.type == 'get').fold(0.0, (sum, item) => sum + item.amount);
//     return totalGot - totalGet;
//   }
// }
//
// // --- GETX CONTROLLER ---
// class TransactionController extends GetxController {
//   var startDate = Rxn<DateTime>();
//   var endDate = Rxn<DateTime>();
//   var searchQuery = ''.obs;
//   var typeFilter = 'all'.obs;
//
//   var selectedTransactionType = 'got'.obs;
//   final amountController = TextEditingController();
//   final descriptionController = TextEditingController();
//   final partnerController = TextEditingController();
//   var modeSelection = 'Cash'.obs;
//
//   var hasImageUploaded = true.obs;
//   var hasPdfUploaded = false.obs;
//
//   var customerList = <CustomerLedger>[
//     CustomerLedger(
//       customerName: 'Kishan Akbari',
//       createdBy: 'Admin Alex',
//       initialEntries: [
//         LedgerEntry(type: 'got', amount: 5000.0, date: DateTime.now().subtract(const Duration(days: 1)), desc: 'Advance Project Milestone 1', partnerName: 'Rajesh Kumar', paymentMode: 'Online', hasPdf: false, hasImage: true),
//         LedgerEntry(type: 'get', amount: 1200.0, date: DateTime.now(), desc: 'Material supply reimbursement out', partnerName: 'Sarah K.', paymentMode: 'Cheque', hasImage: false),
//       ],
//     ),
//     CustomerLedger(
//       customerName: 'Acme Corporation',
//       createdBy: 'Manager Sarah',
//       initialEntries: [
//         LedgerEntry(type: 'got', amount: 15000.0, date: DateTime.now().subtract(const Duration(days: 3)), desc: 'Retainer Initialization Setup', partnerName: 'Sarah K.', paymentMode: 'Online'),
//         LedgerEntry(type: 'get', amount: 450.0, date: DateTime.now().subtract(const Duration(days: 5)), desc: 'Logistics handling support', partnerName: 'Alex Martin', paymentMode: 'Cash', hasImage: true),
//       ],
//     ),
//   ].obs;
//
//   double get totalYouGot => customerList.fold(0.0, (sum, c) => sum + c.entries.where((e) => e.type == 'got').fold(0.0, (s, item) => s + item.amount));
//   double get totalYouGet => customerList.fold(0.0, (sum, c) => sum + c.entries.where((e) => e.type == 'get').fold(0.0, (s, item) => s + item.amount));
//
//   List<CustomerLedger> get filteredCustomers {
//     return customerList.where((customer) {
//       final String query = searchQuery.value.toLowerCase();
//       return query.isEmpty || customer.customerName.toLowerCase().contains(query);
//     }).toList();
//   }
//
//   void toggleTypeFilter(String type) => typeFilter.value = typeFilter.value == type ? 'all' : type;
//   void clearFilters() { startDate.value = null; endDate.value = null; typeFilter.value = 'all'; }
//
//   void addEntryToCustomer(CustomerLedger customer) {
//     if (amountController.text.isEmpty) return;
//
//     customer.entries.insert(0, LedgerEntry(
//       type: selectedTransactionType.value,
//       amount: double.tryParse(amountController.text) ?? 0.0,
//       date: DateTime.now(),
//       desc: descriptionController.text.trim(),
//       partnerName: partnerController.text.isEmpty ? 'Rajesh Kumar' : partnerController.text.trim(),
//       paymentMode: modeSelection.value,
//       hasImage: hasImageUploaded.value,
//       hasPdf: hasPdfUploaded.value,
//     ));
//
//     customerList.refresh();
//
//     amountController.clear();
//     descriptionController.clear();
//     partnerController.clear();
//     modeSelection.value = 'Cash';
//     Get.back();
//   }
//
//   void deleteTransaction(CustomerLedger customer, LedgerEntry entry) {
//     customer.entries.remove(entry);
//     customerList.refresh();
//   }
// }
//
// // --- MAIN MASTER DASHBOARD VIEW ---
// class TransactionPage extends StatelessWidget {
//   final controller = Get.put(TransactionController());
//   TransactionPage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAFAFA),
//       appBar: AppBar(
//         title: const Text(
//           'Customer Dashboard',
//           style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Colors.white, letterSpacing: -0.5),
//         ),
//         backgroundColor: Colors.teal,
//         elevation: 0,
//         centerTitle: false,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildSummaryCard(),
//             _buildDateFilterRow(context),
//             _buildSearchReportRow(),
//             _buildBadgeFilterRow(),
//             const SizedBox(height: 5),
//             Expanded(child: _buildCustomerEntriesList()),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSummaryCard() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Obx(() => Row(
//         children: [
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFE3FCEF), width: 1.5),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('YOU GOT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[500], letterSpacing: 0.8)),
//                         const SizedBox(height: 6),
//                         Text('\$${controller.totalYouGot.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF00875A))),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(color: Color(0xFFE3FCEF), shape: BoxShape.circle),
//                     child: const Icon(Icons.arrow_downward_rounded, size: 14, color: Color(0xFF00875A)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFFFEBE6), width: 1.5),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('YOU GET', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[500], letterSpacing: 0.8)),
//                         const SizedBox(height: 6),
//                         Text('\$${controller.totalYouGet.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFFDE350B))),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(color: Color(0xFFFFEBE6), shape: BoxShape.circle),
//                     child: const Icon(Icons.arrow_upward_rounded, size: 14, color: Color(0xFFDE350B)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       )),
//     );
//   }
//
//   Widget _buildDateFilterRow(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       child: Obx(() {
//         final startTxt = controller.startDate.value == null ? 'Start Date' : DateFormat('dd MMM yyyy').format(controller.startDate.value!);
//         final endTxt = controller.endDate.value == null ? 'End Date' : DateFormat('dd MMM yyyy').format(controller.endDate.value!);
//         final hasFilter = controller.startDate.value != null || controller.endDate.value != null;
//
//         return Row(
//           children: [
//             Expanded(
//               child: _datePickerTile(context, label: startTxt, isActive: controller.startDate.value != null, onTap: () async {
//                 DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                 if (picked != null) controller.startDate.value = picked;
//               }),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: _datePickerTile(context, label: endTxt, isActive: controller.endDate.value != null, onTap: () async {
//                 DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                 if (picked != null) controller.endDate.value = picked;
//               }),
//             ),
//             if (hasFilter) ...[
//               const SizedBox(width: 8),
//               IconButton(
//                 icon: const Icon(Icons.refresh_rounded, color: Color(0xFF757575), size: 18),
//                 onPressed: controller.clearFilters,
//                 style: IconButton.styleFrom(backgroundColor: const Color(0xFFF5F5F5), minimumSize: const Size(40, 40)),
//               )
//             ]
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _datePickerTile(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//         decoration: BoxDecoration(
//           color: isActive ? const Color(0xFFE4EDFF) : const Color(0xFFF4F5F7),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: isActive ? const Color(0xFF3884FF).withOpacity(0.4) : const Color(0xFFEAEAEA), width: 1.2),
//         ),
//         child: Row(
//           children: [
//             Icon(Icons.calendar_month_outlined, size: 16, color: isActive ? const Color(0xFF0052CC) : const Color(0xFF6B778C)),
//             const SizedBox(width: 10),
//             Expanded(child: Text(label, style: TextStyle(color: isActive ? const Color(0xFF0747A6) : const Color(0xFF42526E), fontSize: 13, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
//             Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: isActive ? const Color(0xFF0052CC).withOpacity(0.5) : const Color(0xFFA5B1C2)),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSearchReportRow() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 46,
//               decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
//               child: TextField(
//                 onChanged: (val) => controller.searchQuery.value = val,
//                 style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500),
//                 decoration: const InputDecoration(
//                   hintText: 'Search ledger customers...',
//                   hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
//                   prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF666666), size: 18),
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(vertical: 11),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Container(
//             height: 46, width: 46,
//             decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(12)),
//             child: const Icon(Icons.analytics_outlined, color: Colors.white, size: 18),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBadgeFilterRow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
//       child: Obx(() {
//         final activeFilter = controller.typeFilter.value;
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _filterBadge(label: 'You Got', isActive: activeFilter == 'got', activeBg: const Color(0xFFE3FCEF), activeBorder: const Color(0xFFABF5D1), activeText: const Color(0xFF006644), dotColor: const Color(0xFF00875A), onTap: () => controller.toggleTypeFilter('got')),
//             const SizedBox(width: 10),
//             _filterBadge(label: 'You Get', isActive: activeFilter == 'get', activeBg: const Color(0xFFFFEBE6), activeBorder: const Color(0xFFFFC4B3), activeText: const Color(0xFFBF2600), dotColor: const Color(0xFFDE350B), onTap: () => controller.toggleTypeFilter('get')),
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _filterBadge({required String label, required bool isActive, required Color activeBg, required Color activeBorder, required Color activeText, required Color dotColor, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(color: isActive ? activeBg : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10), border: Border.all(color: isActive ? activeBorder : const Color(0xFFEAEAEA), width: 1.2)),
//         child: Row(
//           children: [
//             Container(width: isActive ? 7 : 5, height: isActive ? 7 : 5, decoration: BoxDecoration(color: isActive ? dotColor : const Color(0xFF9E9E9E), shape: BoxShape.circle)),
//             const SizedBox(width: 8),
//             Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? activeText : const Color(0xFF555555))),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCustomerEntriesList() {
//     return Obx(() {
//       final list = controller.filteredCustomers;
//       if (list.isEmpty) {
//         return const Center(child: Text('No customer profiles discovered.', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)));
//       }
//
//       return ListView.builder(
//         itemCount: list.length,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         itemBuilder: (context, index) {
//           final item = list[index];
//           final finalAmount = item.finalAmount;
//           final isBalanceGot = finalAmount >= 0;
//           final stateColor = isBalanceGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
//
//           return Container(
//             margin: const EdgeInsets.only(bottom: 10),
//             decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFF0F0F0))),
//             child: InkWell(
//               // CLICKS ROUTE TO PAGE 2 (Passing the exact item scope safely)
//               onTap: () => Get.to(() => CustomerDetailPage(customer: item)),
//               borderRadius: BorderRadius.circular(12),
//               child: Padding(
//                 padding: const EdgeInsets.all(14.0),
//                 child: Row(
//                   children: [
//                     Container(
//                       height: 36, width: 36,
//                       decoration: BoxDecoration(color: isBalanceGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6), shape: BoxShape.circle),
//                       child: Icon(isBalanceGot ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 16, color: stateColor),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(item.customerName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1A1A1A))),
//                           const SizedBox(height: 5),
//                           Text('Created By: ${item.createdBy}', style: const TextStyle(color: Color(0xFF666666), fontSize: 11, fontWeight: FontWeight.w500)),
//                         ],
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           '\$${finalAmount.abs().toStringAsFixed(2)}',
//                           style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: stateColor),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(isBalanceGot ? 'Net Inbound' : 'Net Pending', style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.w600)),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
// }








// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
//
// // --- DATA STRUCTURE MODELS ---
// class LedgerEntry {
//   String type; // 'got' or 'get'
//   double amount;
//   DateTime date;
//   String desc;
//   String createdBy;
//   String? attachment; // Optional PDF or Image path descriptor
//
//   LedgerEntry({
//     required this.type,
//     required this.amount,
//     required this.date,
//     required this.desc,
//     required this.createdBy,
//     this.attachment,
//   });
// }
//
// class CustomerLedger {
//   String customerName;
//   String createdBy;
//   var entries = <LedgerEntry>[].obs;
//
//   CustomerLedger({
//     required this.customerName,
//     required this.createdBy,
//     List<LedgerEntry>? initialEntries,
//   }) {
//     if (initialEntries != null) {
//       entries.assignAll(initialEntries);
//     }
//   }
//
//   // Calculates dynamic final amount balance for this specific profile
//   double get finalAmount {
//     double totalGot = entries.where((e) => e.type == 'got').fold(0.0, (sum, item) => sum + item.amount);
//     double totalGet = entries.where((e) => e.type == 'get').fold(0.0, (sum, item) => sum + item.amount);
//     return totalGot - totalGet;
//   }
// }
//
// // --- CONTROLLER ---
// class TransactionController extends GetxController {
//   // Date Filters
//   var startDate = Rxn<DateTime>();
//   var endDate = Rxn<DateTime>();
//
//   // Search & Type Badges Filter
//   var searchQuery = ''.obs;
//   var typeFilter = 'all'.obs; // 'all', 'got', 'get'
//
//   // Form State
//   var selectedTransactionType = 'got'.obs;
//   final amountController = TextEditingController();
//   final descriptionController = TextEditingController();
//   final createdByController = TextEditingController();
//   var attachmentPath = ''.obs;
//
//   // Hierarchical Mock Database structured around Customers
//   var customerList = <CustomerLedger>[
//     CustomerLedger(
//       customerName: 'John Doe Enterprise',
//       createdBy: 'Admin Alex',
//       initialEntries: [
//         LedgerEntry(type: 'got', amount: 5000.0, date: DateTime.now().subtract(const Duration(days: 1)), desc: 'Advance Advance Contract', createdBy: 'Alex Martin', attachment: 'invoice.pdf'),
//         LedgerEntry(type: 'get', amount: 1200.0, date: DateTime.now(), desc: 'Material procurement fee', createdBy: 'Sarah K.'),
//       ],
//     ),
//     CustomerLedger(
//       customerName: 'Acme Corporation',
//       createdBy: 'Manager Sarah',
//       initialEntries: [
//         LedgerEntry(type: 'got', amount: 15000.0, date: DateTime.now().subtract(const Duration(days: 3)), desc: 'Initial Setup Fund', createdBy: 'Sarah K.'),
//         LedgerEntry(type: 'get', amount: 450.0, date: DateTime.now().subtract(const Duration(days: 5)), desc: 'Freelance Logistics support', createdBy: 'Alex Martin', attachment: 'receipt.png'),
//       ],
//     ),
//   ].obs;
//
//   // Global Dynamic Summary Calculators across all customers
//   double get totalYouGot {
//     return customerList.fold(0.0, (sum, customer) => sum + customer.entries.where((e) => e.type == 'got').fold(0.0, (s, item) => s + item.amount));
//   }
//
//   double get totalYouGet {
//     return customerList.fold(0.0, (sum, customer) => sum + customer.entries.where((e) => e.type == 'get').fold(0.0, (s, item) => s + item.amount));
//   }
//
//   // Reactive Filtered Customer List
//   List<CustomerLedger> get filteredCustomers {
//     return customerList.where((customer) {
//       final String query = searchQuery.value.toLowerCase();
//
//       // Filter main dashboard list by customer name matching search query
//       if (query.isNotEmpty && !customer.customerName.toLowerCase().contains(query)) {
//         return false;
//       }
//       return true;
//     }).toList();
//   }
//
//   void toggleTypeFilter(String type) {
//     typeFilter.value = typeFilter.value == type ? 'all' : type;
//   }
//
//   void clearFilters() {
//     startDate.value = null;
//     endDate.value = null;
//     typeFilter.value = 'all';
//   }
//
//   void addEntryToCustomer(CustomerLedger customer) {
//     if (amountController.text.isEmpty) return;
//
//     customer.entries.insert(0, LedgerEntry(
//       type: selectedTransactionType.value,
//       amount: double.tryParse(amountController.text) ?? 0.0,
//       date: DateTime.now(),
//       desc: descriptionController.text.trim(),
//       createdBy: createdByController.text.isEmpty ? 'System Admin' : createdByController.text.trim(),
//       attachment: attachmentPath.value.isEmpty ? null : attachmentPath.value,
//     ));
//
//     customerList.refresh(); // Triggers update to parent screens instantly
//
//     amountController.clear();
//     descriptionController.clear();
//     createdByController.clear();
//     attachmentPath.value = '';
//     Get.back();
//   }
// }
//
// // --- MAIN ORIGINAL TRANSACTIONS VIEW (MODIFIED FOR CUSTOMER CARDS) ---
// class TransactionPage extends StatelessWidget {
//   final controller = Get.put(TransactionController());
//
//   TransactionPage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAFAFA),
//       appBar: AppBar(
//         title: const Text(
//           'Customer Dashboard',
//           style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Colors.white, letterSpacing: -0.5),
//         ),
//         backgroundColor: Colors.teal,
//         elevation: 0,
//         centerTitle: false,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildSummaryCard(),
//             _buildDateFilterRow(context),
//             _buildSearchReportRow(),
//             _buildBadgeFilterRow(),
//             const SizedBox(height: 5),
//             Expanded(child: _buildCustomerEntriesList()),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSummaryCard() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Obx(() => Row(
//         children: [
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFE3FCEF), width: 1.5),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('YOU GOT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[500], letterSpacing: 0.8)),
//                         const SizedBox(height: 6),
//                         Text('\$${controller.totalYouGot.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF00875A))),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(color: Color(0xFFE3FCEF), shape: BoxShape.circle),
//                     child: const Icon(Icons.arrow_downward_rounded, size: 14, color: Color(0xFF00875A)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFFFEBE6), width: 1.5),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('YOU GET', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[500], letterSpacing: 0.8)),
//                         const SizedBox(height: 6),
//                         Text('\$${controller.totalYouGet.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFFDE350B))),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(color: Color(0xFFFFEBE6), shape: BoxShape.circle),
//                     child: const Icon(Icons.arrow_upward_rounded, size: 14, color: Color(0xFFDE350B)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       )),
//     );
//   }
//
//   Widget _buildDateFilterRow(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       child: Obx(() {
//         final startTxt = controller.startDate.value == null ? 'Start Date' : DateFormat('dd MMM yyyy').format(controller.startDate.value!);
//         final endTxt = controller.endDate.value == null ? 'End Date' : DateFormat('dd MMM yyyy').format(controller.endDate.value!);
//         final hasFilter = controller.startDate.value != null || controller.endDate.value != null;
//
//         return Row(
//           children: [
//             Expanded(
//               child: _datePickerTile(context, label: startTxt, isActive: controller.startDate.value != null, onTap: () async {
//                 DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                 if (picked != null) controller.startDate.value = picked;
//               }),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: _datePickerTile(context, label: endTxt, isActive: controller.endDate.value != null, onTap: () async {
//                 DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                 if (picked != null) controller.endDate.value = picked;
//               }),
//             ),
//             if (hasFilter) ...[
//               const SizedBox(width: 8),
//               IconButton(
//                 icon: const Icon(Icons.refresh_rounded, color: Color(0xFF757575), size: 18),
//                 onPressed: controller.clearFilters,
//                 style: IconButton.styleFrom(backgroundColor: const Color(0xFFF5F5F5), minimumSize: const Size(40, 40)),
//               )
//             ]
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _datePickerTile(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//         decoration: BoxDecoration(
//           color: isActive ? const Color(0xFFE4EDFF) : const Color(0xFFF4F5F7),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: isActive ? const Color(0xFF3884FF).withOpacity(0.4) : const Color(0xFFEAEAEA), width: 1.2),
//         ),
//         child: Row(
//           children: [
//             Icon(Icons.calendar_month_outlined, size: 16, color: isActive ? const Color(0xFF0052CC) : const Color(0xFF6B778C)),
//             const SizedBox(width: 10),
//             Expanded(child: Text(label, style: TextStyle(color: isActive ? const Color(0xFF0747A6) : const Color(0xFF42526E), fontSize: 13, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
//             Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: isActive ? const Color(0xFF0052CC).withOpacity(0.5) : const Color(0xFFA5B1C2)),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSearchReportRow() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 46,
//               decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
//               child: TextField(
//                 onChanged: (val) => controller.searchQuery.value = val,
//                 style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500),
//                 decoration: const InputDecoration(
//                   hintText: 'Search ledger customers...',
//                   hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
//                   prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF666666), size: 18),
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(vertical: 11),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Container(
//             height: 46, width: 46,
//             decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(12)),
//             child: const Icon(Icons.analytics_outlined, color: Colors.white, size: 18),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBadgeFilterRow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
//       child: Obx(() {
//         final activeFilter = controller.typeFilter.value;
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _filterBadge(label: 'You Got', isActive: activeFilter == 'got', activeBg: const Color(0xFFE3FCEF), activeBorder: const Color(0xFFABF5D1), activeText: const Color(0xFF006644), dotColor: const Color(0xFF00875A), onTap: () => controller.toggleTypeFilter('got')),
//             const SizedBox(width: 10),
//             _filterBadge(label: 'You Get', isActive: activeFilter == 'get', activeBg: const Color(0xFFFFEBE6), activeBorder: const Color(0xFFFFC4B3), activeText: const Color(0xFFBF2600), dotColor: const Color(0xFFDE350B), onTap: () => controller.toggleTypeFilter('get')),
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _filterBadge({required String label, required bool isActive, required Color activeBg, required Color activeBorder, required Color activeText, required Color dotColor, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(color: isActive ? activeBg : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10), border: Border.all(color: isActive ? activeBorder : const Color(0xFFEAEAEA), width: 1.2)),
//         child: Row(
//           children: [
//             Container(width: isActive ? 7 : 5, height: isActive ? 7 : 5, decoration: BoxDecoration(color: isActive ? dotColor : const Color(0xFF9E9E9E), shape: BoxShape.circle)),
//             const SizedBox(width: 8),
//             Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? activeText : const Color(0xFF555555))),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // --- UPDATED MAIN CUSTOMER RECORDS LIST VIEW ---
//   Widget _buildCustomerEntriesList() {
//     return Obx(() {
//       final list = controller.filteredCustomers;
//       if (list.isEmpty) {
//         return const Center(child: Text('No matching customer profiles found.', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)));
//       }
//
//       return ListView.builder(
//         itemCount: list.length,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         itemBuilder: (context, index) {
//           final item = list[index];
//           final finalAmount = item.finalAmount;
//           final isBalanceGot = finalAmount >= 0;
//           final stateColor = isBalanceGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
//
//           return Container(
//             margin: const EdgeInsets.only(bottom: 10),
//             decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFF0F0F0))),
//             child: InkWell(
//               // Click switches layout display directly to Customer Detail History
//               onTap: () => Get.to(() => CustomerDetailPage(customer: item)),
//               borderRadius: BorderRadius.circular(12),
//               child: Padding(
//                 padding: const EdgeInsets.all(14.0),
//                 child: Row(
//                   children: [
//                     Container(
//                       height: 36, width: 36,
//                       decoration: BoxDecoration(color: isBalanceGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6), shape: BoxShape.circle),
//                       child: Icon(isBalanceGot ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 16, color: stateColor),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(item.customerName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1A1A1A))),
//                           const SizedBox(height: 5),
//                           Text('Created By: ${item.createdBy}', style: const TextStyle(color: Color(0xFF666666), fontSize: 11, fontWeight: FontWeight.w500)),
//                         ],
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           '\$${finalAmount.abs().toStringAsFixed(2)}',
//                           style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: stateColor),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(isBalanceGot ? 'Net Inbound' : 'Net Pending', style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.w600)),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
// }
//
// // --- NEW REQUIREMENT: CUSTOMER DETAILED ENTRIES HISTORY LEDGER VIEW ---
// class CustomerDetailPage extends StatelessWidget {
//   final CustomerLedger customer;
//   final controller = Get.find<TransactionController>();
//
//   CustomerDetailPage({Key? key, required this.customer}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAFAFA),
//       appBar: AppBar(
//         title: Text('${customer.customerName} History', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
//         backgroundColor: Colors.teal,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(child: _buildTransactionLedgerCards()),
//             _buildBottomButtons(context),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTransactionLedgerCards() {
//     return Obx(() {
//       final entries = customer.entries;
//       if (entries.isEmpty) {
//         return const Center(child: Text('No payment list entries recorded yet.', style: TextStyle(color: Colors.grey)));
//       }
//
//       return ListView.builder(
//         itemCount: entries.length,
//         padding: const EdgeInsets.all(16),
//         itemBuilder: (context, index) {
//           final tx = entries[index];
//           final isGot = tx.type == 'got';
//           final baseColor = isGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
//
//           return Container(
//             margin: const EdgeInsets.only(bottom: 12),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: isGot ? const Color(0xFFABF5D1).withOpacity(0.4) : const Color(0xFFFFC4B3).withOpacity(0.4)),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(14),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(color: isGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6), borderRadius: BorderRadius.circular(6)),
//                         child: Text(isGot ? 'PAYMENT IN (YOU GOT)' : 'PAYMENT OUT (YOU GET)', style: TextStyle(color: baseColor, fontSize: 10, fontWeight: FontWeight.bold)),
//                       ),
//                       Text('${isGot ? "+" : "-"} \$${tx.amount.toStringAsFixed(2)}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: baseColor)),
//                     ],
//                   ),
//                   if (tx.desc.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(tx.desc, style: const TextStyle(fontSize: 13, color: Color(0xFF2D3748))),
//                   ],
//                   const SizedBox(height: 12),
//                   const Divider(height: 1, color: Color(0xFFEEEEEE)),
//                   const SizedBox(height: 8),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text('By: ${tx.createdBy}', style: TextStyle(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500)),
//                       Row(
//                         children: [
//                           if (tx.attachment != null) ...[
//                             Icon(tx.attachment!.contains('.pdf') ? Icons.picture_as_pdf_rounded : Icons.image_rounded, size: 14, color: Colors.teal),
//                             const SizedBox(width: 4),
//                             const Text('Attached', style: TextStyle(fontSize: 11, color: Colors.teal, fontWeight: FontWeight.w600)),
//                             const SizedBox(width: 12),
//                           ],
//                           Text(DateFormat('dd MMM yyyy, hh:mm a').format(tx.date), style: TextStyle(color: Colors.grey[400], fontSize: 10)),
//                         ],
//                       )
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
//
//   Widget _buildBottomButtons(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFEEEEEE)))),
//       child: Row(
//         children: [
//           Expanded(
//             child: InkWell(
//               onTap: () {
//                 controller.selectedTransactionType.value = 'get';
//                 _showEntryBottomSheet(context);
//               },
//               borderRadius: BorderRadius.circular(12),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(color: const Color(0xFFFFEBE6), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFFC4B3), width: 1.5)),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.arrow_upward_rounded, color: Color(0xFFBF2600), size: 16),
//                     SizedBox(width: 8),
//                     Text('YOU GET', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFFBF2600), fontSize: 13, letterSpacing: 0.5)),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: InkWell(
//               onTap: () {
//                 controller.selectedTransactionType.value = 'got';
//                 _showEntryBottomSheet(context);
//               },
//               borderRadius: BorderRadius.circular(12),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(color: const Color(0xFFE3FCEF), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFABF5D1), width: 1.5)),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.arrow_downward_rounded, color: Color(0xFF006644), size: 16),
//                     SizedBox(width: 8),
//                     Text('YOU GOT', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF006644), fontSize: 13, letterSpacing: 0.5)),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showEntryBottomSheet(BuildContext context) {
//     Get.bottomSheet(
//       Container(
//         padding: EdgeInsets.only(top: 16, left: 24, right: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
//         decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2)))),
//               const SizedBox(height: 20),
//               Obx(() => Text(
//                 controller.selectedTransactionType.value == 'got' ? 'New Entry: Inbound Payment' : 'New Entry: Outbound Payment',
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//               )),
//               const SizedBox(height: 16),
//               TextField(
//                 controller: controller.amountController,
//                 keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                 decoration: InputDecoration(labelText: 'Amount', filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: controller.descriptionController,
//                 decoration: InputDecoration(labelText: 'Description Notes', filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: controller.createdByController,
//                 decoration: InputDecoration(labelText: 'Entry Created By Name', filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
//               ),
//               const SizedBox(height: 14),
//
//               // --- OPTIONAL DOCUMENT ATTACHMENT BOX ---
//               InkWell(
//                 onTap: () => controller.attachmentPath.value = 'doc_receipt.pdf', // Simulating upload interaction hook
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//                   decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.attach_file_rounded, size: 18, color: Colors.blueGrey),
//                       const SizedBox(width: 8),
//                       Obx(() => Text(
//                         controller.attachmentPath.value.isEmpty ? 'Attach Receipt (PDF/Image)' : 'Attached: ${controller.attachmentPath.value}',
//                         style: TextStyle(fontSize: 12, color: controller.attachmentPath.value.isEmpty ? Colors.grey : Colors.teal[700], fontWeight: FontWeight.bold),
//                       )),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => controller.addEntryToCustomer(customer),
//                   style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A1A1A), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//                   child: const Text('Save Record Ledger', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
//
// import 'TransactionDetailPage.dart';
//
// class TransactionController extends GetxController {
//   // Date Filters
//   var startDate = Rxn<DateTime>();
//   var endDate = Rxn<DateTime>();
//
//   // Search & Type Badges Filter
//   var searchQuery = ''.obs;
//   var typeFilter = 'all'.obs; // 'all', 'got', 'get'
//
//   // Form State
//   var selectedPaymentMode = 'Cash'.obs;
//   final amountController = TextEditingController();
//   final descriptionController = TextEditingController();
//
//   // Dummy Data for Entries
//   var allEntries = <Map<String, dynamic>>[
//     {'type': 'got', 'amount': 5000.0, 'mode': 'Online', 'date': DateTime.now().subtract(const Duration(days: 1)), 'desc': ''},
//     {'type': 'get', 'amount': 1200.0, 'mode': 'Cash', 'date': DateTime.now(), 'desc': ''},
//     {'type': 'got', 'amount': 15000.0, 'mode': 'Cheque', 'date': DateTime.now().subtract(const Duration(days: 3)), 'desc': ''},
//     {'type': 'get', 'amount': 450.0, 'mode': 'Other', 'date': DateTime.now().subtract(const Duration(days: 5)), 'desc': 'Freelance'},
//   ].obs;
//
//   // Dynamic Summary Calculators
//   double get totalYouGot {
//     return allEntries.where((e) => e['type'] == 'got').fold(0.0, (sum, item) => sum + item['amount']);
//   }
//
//   double get totalYouGet {
//     return allEntries.where((e) => e['type'] == 'get').fold(0.0, (sum, item) => sum + item['amount']);
//   }
//
//   // Reactive Filtered List
//   List<Map<String, dynamic>> get filteredEntries {
//     return allEntries.where((entry) {
//       final DateTime entryDate = entry['date'];
//       final String query = searchQuery.value.toLowerCase();
//       final String type = entry['type'];
//
//       if (typeFilter.value != 'all' && type != typeFilter.value) return false;
//
//       if (startDate.value != null && entryDate.isBefore(startDate.value!)) return false;
//       if (endDate.value != null && entryDate.isAfter(endDate.value!.add(const Duration(days: 1)))) return false;
//
//       if (query.isNotEmpty) {
//         final String mode = entry['mode'].toString().toLowerCase();
//         final String amount = entry['amount'].toString();
//         final String desc = entry['desc'].toString().toLowerCase();
//         if (!mode.contains(query) && !amount.contains(query) && !desc.contains(query)) return false;
//       }
//       return true;
//     }).toList();
//   }
//
//   void toggleTypeFilter(String type) {
//     if (typeFilter.value == type) {
//       typeFilter.value = 'all';
//     } else {
//       typeFilter.value = type;
//     }
//   }
//
//   void clearFilters() {
//     startDate.value = null;
//     endDate.value = null;
//     typeFilter.value = 'all';
//   }
//
//   void addEntry(String type) {
//     if (amountController.text.isEmpty) return;
//
//     allEntries.insert(0, {
//       'type': type,
//       'amount': double.tryParse(amountController.text) ?? 0.0,
//       'mode': selectedPaymentMode.value,
//       'date': DateTime.now(),
//       'desc': selectedPaymentMode.value == 'Other' ? descriptionController.text : '',
//     });
//
//     amountController.clear();
//     descriptionController.clear();
//     selectedPaymentMode.value = 'Cash';
//     Get.back();
//   }
// }
//
// class TransactionPage extends StatelessWidget {
//   final controller = Get.put(TransactionController());
//
//   TransactionPage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final mediaQuery = MediaQuery.of(context);
//     final isKeyboardOpen = mediaQuery.viewInsets.bottom > 0;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAFAFA),
//       appBar: AppBar(
//         title: const Text(
//           'Customer Dashboard',
//           style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Colors.white, letterSpacing: -0.5),
//         ),
//         backgroundColor: Colors.teal,
//         elevation: 0,
//         centerTitle: false,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildSummaryCard(),
//             _buildDateFilterRow(context),
//             _buildSearchReportRow(),
//             _buildBadgeFilterRow(),
//             const SizedBox(height: 5),
//             Expanded(child: _buildEntriesList()),
//             if (!isKeyboardOpen) _buildBottomButtons(context),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   Widget _buildSummaryCard() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Obx(() => Row(
//         children: [
//           // --- 1. Total You Got Card Segment ---
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFE3FCEF), width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFF00875A).withOpacity(0.02),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'YOU GOT',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                             color: Colors.grey[500],
//                             letterSpacing: 0.8,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           '\$${controller.totalYouGot.toStringAsFixed(2)}',
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w800,
//                             color: Color(0xFF00875A),
//                             letterSpacing: -0.3,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(
//                       color: Color(0xFFE3FCEF),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.arrow_downward_rounded,
//                       size: 14,
//                       color: Color(0xFF00875A),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 12),
//
//           // --- 2. Total You Get Card Segment ---
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFFFF),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: const Color(0xFFFFEBE6), width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFFDE350B).withOpacity(0.02),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'YOU GET',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                             color: Colors.grey[500],
//                             letterSpacing: 0.8,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           '\$${controller.totalYouGet.toStringAsFixed(2)}',
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w800,
//                             color: Color(0xFFDE350B),
//                             letterSpacing: -0.3,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(
//                       color: Color(0xFFFFEBE6),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.arrow_upward_rounded,
//                       size: 14,
//                       color: Color(0xFFDE350B),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       )),
//     );
//   }
//
//
//   // --- 2. Minimalist Date Filters ---
//   Widget _buildDateFilterRow(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       child: Obx(() {
//         final startTxt = controller.startDate.value == null ? 'Start Date' : DateFormat('dd MMM yyyy').format(controller.startDate.value!);
//         final endTxt = controller.endDate.value == null ? 'End Date' : DateFormat('dd MMM yyyy').format(controller.endDate.value!);
//         final hasFilter = controller.startDate.value != null || controller.endDate.value != null;
//
//         return Row(
//           children: [
//             Expanded(
//               child: _datePickerTile(
//                 context,
//                 label: startTxt,
//                 isActive: controller.startDate.value != null,
//                 onTap: () async {
//                   DateTime? picked = await showDatePicker(
//                       context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                   if (picked != null) controller.startDate.value = picked;
//                 },
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: _datePickerTile(
//                 context,
//                 label: endTxt,
//                 isActive: controller.endDate.value != null,
//                 onTap: () async {
//                   DateTime? picked = await showDatePicker(
//                       context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
//                   if (picked != null) controller.endDate.value = picked;
//                 },
//               ),
//             ),
//             if (hasFilter) ...[
//               const SizedBox(width: 8),
//               IconButton(
//                 icon: const Icon(Icons.refresh_rounded, color: Color(0xFF757575), size: 18),
//                 onPressed: controller.clearFilters,
//                 style: IconButton.styleFrom(backgroundColor: const Color(0xFFF5F5F5), minimumSize: const Size(40, 40)),
//               )
//             ]
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _datePickerTile(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 180),
//         curve: Curves.easeInOut,
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//         decoration: BoxDecoration(
//           // Soft corporate indigo tint when active, crisp neutral surface when empty
//           color: isActive ? const Color(0xFFE4EDFF) : const Color(0xFFF4F5F7),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isActive ? const Color(0xFF3884FF).withOpacity(0.4) : const Color(0xFFEAEAEA),
//             width: 1.2,
//           ),
//           boxShadow: isActive ? [
//             BoxShadow(
//               color: const Color(0xFF3884FF).withOpacity(0.04),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             )
//           ] : [],
//         ),
//         child: Row(
//           children: [
//             // High-end minimalist line-art calendar icon
//             Icon(
//               Icons.calendar_month_outlined,
//               size: 16,
//               color: isActive ? const Color(0xFF0052CC) : const Color(0xFF6B778C),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 label,
//                 style: TextStyle(
//                   color: isActive ? const Color(0xFF0747A6) : const Color(0xFF42526E),
//                   fontSize: 13,
//                   fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
//                   letterSpacing: isActive ? -0.1 : 0,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             // Subtle chevron indicator to imply interactivity
//             Icon(
//               Icons.keyboard_arrow_down_rounded,
//               size: 14,
//               color: isActive ? const Color(0xFF0052CC).withOpacity(0.5) : const Color(0xFFA5B1C2),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
// // --- 3. Seamless Search & Report (Premium Layout Alignment) ---
//   Widget _buildSearchReportRow() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
//       child: Row(
//         children: [
//           // --- Search bar Input field ---
//           Expanded(
//             child: Obx(() {
//               final hasSearchText = controller.searchQuery.value.isNotEmpty;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 150),
//                 height: 46,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF5F5F5),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: hasSearchText ? const Color(0xFF1A1A1A).withOpacity(0.15) : Colors.transparent,
//                     width: 1,
//                   ),
//                 ),
//                 child: TextField(
//                   onChanged: (val) => controller.searchQuery.value = val,
//                   style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500),
//                   decoration: const InputDecoration(
//                     hintText: 'Search ledger entries...',
//                     hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13, fontWeight: FontWeight.w400),
//                     prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF666666), size: 18),
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.symmetric(vertical: 11),
//                   ),
//                 ),
//               );
//             }),
//           ),
//
//           const SizedBox(width: 10),
//
//           // --- Premium Unified Report Button ---
//           InkWell(
//             onTap: () {}, // Add PDF generation logic here
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               height: 46,
//               width: 46,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF1A1A1A), // Clean matching tech charcoal
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFF1A1A1A).withOpacity(0.1),
//                     blurRadius: 8,
//                     offset: const Offset(0, 3),
//                   )
//                 ],
//               ),
//               child: const Icon(
//                 Icons.analytics_outlined, // More professional report layout icon
//                 color: Colors.white,
//                 size: 18,
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
// // --- 4. Thin-Border Filter Badges (Pill Styling Optimization) ---
//   Widget _buildBadgeFilterRow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
//       child: Obx(() {
//         final activeFilter = controller.typeFilter.value;
//
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _filterBadge(
//               label: 'You Got',
//               isActive: activeFilter == 'got',
//               activeBg: const Color(0xFFE3FCEF),
//               activeBorder: const Color(0xFFABF5D1),
//               activeText: const Color(0xFF006644),
//               dotColor: const Color(0xFF00875A),
//               onTap: () => controller.toggleTypeFilter('got'),
//             ),
//             const SizedBox(width: 10),
//             _filterBadge(
//               label: 'You Get',
//               isActive: activeFilter == 'get',
//               activeBg: const Color(0xFFFFEBE6),
//               activeBorder: const Color(0xFFFFC4B3),
//               activeText: const Color(0xFFBF2600),
//               dotColor: const Color(0xFFDE350B),
//               onTap: () => controller.toggleTypeFilter('get'),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _filterBadge({
//     required String label,
//     required bool isActive,
//     required Color activeBg,
//     required Color activeBorder,
//     required Color activeText,
//     required Color dotColor,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(20), // Premium modern pill shape
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         curve: Curves.fastOutSlowIn,
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: isActive ? activeBg : const Color(0xFFF5F5F5),
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: isActive ? activeBorder : const Color(0xFFEAEAEA),
//             width: 1.2,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Dynamic status indicator micro-dot
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               width: isActive ? 7 : 5,
//               height: isActive ? 7 : 5,
//               decoration: BoxDecoration(
//                 color: isActive ? dotColor : const Color(0xFF9E9E9E),
//                 shape: BoxShape.circle,
//               ),
//             ),
//             const SizedBox(width: 8),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
//                 color: isActive ? activeText : const Color(0xFF555555),
//                 letterSpacing: 0.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   Widget _buildEntriesList() {
//     return Obx(() {
//       final list = controller.filteredEntries;
//       if (list.isEmpty) {
//         return const Center(
//           child: Text(
//             'No matching transactions.',
//             style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
//           ),
//         );
//       }
//
//       return ListView.builder(
//         itemCount: list.length,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         itemBuilder: (context, index) {
//           final item = list[index];
//           final isGot = item['type'] == 'got';
//           final baseColor = isGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
//
//           return Container(
//             margin: const EdgeInsets.only(bottom: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: const Color(0xFFF0F0F0)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.015),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 )
//               ],
//             ),
//             child: InkWell(
//               // --- Tap action opens the premium detail page with dynamic item data ---
//               onTap: () => Get.to(() => TransactionDetailPage(transactionItem: item,)),
//               borderRadius: BorderRadius.circular(12),
//               child: Padding(
//                 padding: const EdgeInsets.all(14.0),
//                 child: Row(
//                   children: [
//                     Container(
//                       height: 36,
//                       width: 36,
//                       decoration: BoxDecoration(
//                         color: isGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6),
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         isGot ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
//                         size: 16,
//                         color: baseColor,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             isGot ? 'Received From' : 'Gave / Get To',
//                             style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF1A1A1A)),
//                           ),
//                           const SizedBox(height: 5),
//                           Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFF5F5F5),
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 child: Text(
//                                   item['mode'],
//                                   style: const TextStyle(color: Color(0xFF666666), fontSize: 10, fontWeight: FontWeight.w600),
//                                 ),
//                               ),
//                               if (item['desc'].toString().isNotEmpty) ...[
//                                 const SizedBox(width: 8),
//                                 Expanded(
//                                   child: Text(
//                                     item['desc'],
//                                     style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                               ]
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           '${isGot ? "+" : "-"} \$${item['amount'].toStringAsFixed(2)}',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w700,
//                             color: baseColor,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           DateFormat('dd MMM yyyy').format(item['date']),
//                           style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 10),
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
//
// // --- 6. Bottom Sticky Action Buttons (Modern Soft-Tint Edition) ---
//   Widget _buildBottomButtons(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
//       ),
//       child: Row(
//         children: [
//           // --- You Get Button (Soft Outgoing Red) ---
//           Expanded(
//             child: InkWell(
//               onTap: () => _showEntryBottomSheet(context, 'get'),
//               borderRadius: BorderRadius.circular(12),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFEBE6), // Faint Crimson surface tint
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: const Color(0xFFFFC4B3), width: 1.5), // Crisp thin red border
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.arrow_upward_rounded,
//                       color: Color(0xFFBF2600), // Deep high-contrast red icon
//                       size: 16,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       'YOU GET',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFFBF2600), // Deep readable red text
//                         fontSize: 13,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 12),
//
//           // --- You Got Button (Soft Incoming Green) ---
//           Expanded(
//             child: InkWell(
//               onTap: () => _showEntryBottomSheet(context, 'got'),
//               borderRadius: BorderRadius.circular(12),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFE3FCEF), // Faint Emerald surface tint
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: const Color(0xFFABF5D1), width: 1.5), // Crisp thin green border
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.arrow_downward_rounded,
//                       color: Color(0xFF006644), // Deep high-contrast green icon
//                       size: 16,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       'YOU GOT',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF006644), // Deep readable green text
//                         fontSize: 13,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   // --- 7. Clean Form Entry Drawer ---
//   void _showEntryBottomSheet(BuildContext context, String type) {
//     final isGot = type == 'got';
//
//     Get.bottomSheet(
//       Container(
//         padding: EdgeInsets.only(
//           top: 12, left: 24, right: 24,
//           bottom: MediaQuery.of(context).viewInsets.bottom + 24,
//         ),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2)))),
//               const SizedBox(height: 24),
//               Text(
//                 isGot ? 'New Entry: Incoming' : 'New Entry: Outgoing',
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: controller.amountController,
//                 keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                 style: const TextStyle(fontSize: 15),
//                 decoration: InputDecoration(
//                   labelText: 'Amount',
//                   labelStyle: const TextStyle(color: Color(0xFF757575)),
//                   prefixIcon: const Icon(Icons.attach_money_rounded, size: 18),
//                   filled: true,
//                   fillColor: const Color(0xFFF5F5F5),
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 value: controller.selectedPaymentMode.value,
//                 style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
//                 decoration: InputDecoration(
//                   labelText: 'Method',
//                   labelStyle: const TextStyle(color: Color(0xFF757575)),
//                   prefixIcon: const Icon(Icons.account_balance_wallet_rounded, size: 18),
//                   filled: true,
//                   fillColor: const Color(0xFFF5F5F5),
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
//                 ),
//                 items: ['Cash', 'Online', 'Cheque', 'Other'].map((String mode) {
//                   return DropdownMenuItem<String>(value: mode, child: Text(mode));
//                 }).toList(),
//                 onChanged: (value) {
//                   if (value != null) controller.selectedPaymentMode.value = value;
//                 },
//               ),
//               Obx(() {
//                 if (controller.selectedPaymentMode.value == 'Other') {
//                   return Padding(
//                     padding: const EdgeInsets.only(top: 12.0),
//                     child: TextField(
//                       controller: controller.descriptionController,
//                       style: const TextStyle(fontSize: 15),
//                       decoration: InputDecoration(
//                         labelText: 'Description',
//                         labelStyle: const TextStyle(color: Color(0xFF757575)),
//                         prefixIcon: const Icon(Icons.notes_rounded, size: 18),
//                         filled: true,
//                         fillColor: const Color(0xFFF5F5F5),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
//                       ),
//                     ),
//                   );
//                 }
//                 return const SizedBox.shrink();
//               }),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => controller.addEntry(type),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF1A1A1A),
//                     elevation: 0,
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                   ),
//                   child: const Text('Confirm Entry', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
// }