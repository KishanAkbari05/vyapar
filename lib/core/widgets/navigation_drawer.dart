import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/party/presentation/controllers/customer_controller.dart';
import '../../features/ledger/presentation/controllers/transaction_controller.dart';
import '../../features/party/presentation/pages/dashboard_page.dart';
import '../../features/ledger/presentation/pages/transaction_page.dart';
import '../../features/auth/presentation/pages/profile_page.dart';

enum DrawerActiveItem {
  customerList,
  supplierList,
  customerLedger,
  supplierLedger,
  profile,
}

class AppDrawer extends StatelessWidget {
  final DrawerActiveItem activeItem;

  const AppDrawer({
    super.key,
    required this.activeItem,
  });

  @override
  Widget build(BuildContext context) {
    // Retrieve or initialize controllers
    final CustomerController customerController = Get.isRegistered<CustomerController>()
        ? Get.find<CustomerController>()
        : Get.put(CustomerController());

    final TransactionController transactionController = Get.isRegistered<TransactionController>()
        ? Get.find<TransactionController>()
        : Get.put(TransactionController());

    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Obx(() => DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff1E40AF), Color(0xff3B82F6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  customerController.businessName.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Vyapar Ledger Navigation",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          )),
          
          // Section Title: Directories
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Text(
              "DIRECTORIES",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xff64748B),
                letterSpacing: 1.0,
              ),
            ),
          ),
          
          ListTile(
            leading: Icon(
              Icons.people_alt_rounded,
              color: activeItem == DrawerActiveItem.customerList ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            title: Text(
              'Customer List',
              style: TextStyle(
                fontWeight: activeItem == DrawerActiveItem.customerList ? FontWeight.w700 : FontWeight.w500,
                color: activeItem == DrawerActiveItem.customerList ? const Color(0xff2563EB) : const Color(0xff1E293B),
              ),
            ),
            selected: activeItem == DrawerActiveItem.customerList,
            selectedTileColor: const Color(0xffEFF6FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            onTap: () {
              customerController.currentPartyType.value = 'Customer';
              customerController.loadCustomers();
              Get.offAll(() => DashboardScreen());
            },
          ),
          
          ListTile(
            leading: Icon(
              Icons.local_shipping_rounded,
              color: activeItem == DrawerActiveItem.supplierList ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            title: Text(
              'Supplier List',
              style: TextStyle(
                fontWeight: activeItem == DrawerActiveItem.supplierList ? FontWeight.w700 : FontWeight.w500,
                color: activeItem == DrawerActiveItem.supplierList ? const Color(0xff2563EB) : const Color(0xff1E293B),
              ),
            ),
            selected: activeItem == DrawerActiveItem.supplierList,
            selectedTileColor: const Color(0xffEFF6FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            onTap: () {
              customerController.currentPartyType.value = 'Supplier';
              customerController.loadCustomers();
              Get.offAll(() => DashboardScreen());
            },
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(height: 24, color: Color(0xffE2E8F0)),
          ),
          
          // Section Title: Ledger Statements
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Text(
              "STATEMENT LEDGERS",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xff64748B),
                letterSpacing: 1.0,
              ),
            ),
          ),
          
          ListTile(
            leading: Icon(
              Icons.receipt_long_rounded,
              color: activeItem == DrawerActiveItem.customerLedger ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            title: Text(
              'Customer Ledger',
              style: TextStyle(
                fontWeight: activeItem == DrawerActiveItem.customerLedger ? FontWeight.w700 : FontWeight.w500,
                color: activeItem == DrawerActiveItem.customerLedger ? const Color(0xff2563EB) : const Color(0xff1E293B),
              ),
            ),
            selected: activeItem == DrawerActiveItem.customerLedger,
            selectedTileColor: const Color(0xffEFF6FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            onTap: () {
              transactionController.currentPartyType.value = 'Customer';
              transactionController.loadAllLedgers();
              Get.offAll(() => TransactionPage());
            },
          ),
          
          ListTile(
            leading: Icon(
              Icons.assessment_rounded,
              color: activeItem == DrawerActiveItem.supplierLedger ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            title: Text(
              'Supplier Ledger',
              style: TextStyle(
                fontWeight: activeItem == DrawerActiveItem.supplierLedger ? FontWeight.w700 : FontWeight.w500,
                color: activeItem == DrawerActiveItem.supplierLedger ? const Color(0xff2563EB) : const Color(0xff1E293B),
              ),
            ),
            selected: activeItem == DrawerActiveItem.supplierLedger,
            selectedTileColor: const Color(0xffEFF6FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            onTap: () {
              transactionController.currentPartyType.value = 'Supplier';
              transactionController.loadAllLedgers();
              Get.offAll(() => TransactionPage());
            },
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(height: 24, color: Color(0xffE2E8F0)),
          ),
          
          // Section Title: Account & Settings
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Text(
              "ACCOUNT",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xff64748B),
                letterSpacing: 1.0,
              ),
            ),
          ),
          
          ListTile(
            leading: Icon(
              Icons.account_circle_rounded,
              color: activeItem == DrawerActiveItem.profile ? const Color(0xff2563EB) : const Color(0xff64748B),
            ),
            title: Text(
              'My Profile',
              style: TextStyle(
                fontWeight: activeItem == DrawerActiveItem.profile ? FontWeight.w700 : FontWeight.w500,
                color: activeItem == DrawerActiveItem.profile ? const Color(0xff2563EB) : const Color(0xff1E293B),
              ),
            ),
            selected: activeItem == DrawerActiveItem.profile,
            selectedTileColor: const Color(0xffEFF6FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            onTap: () {
              Get.offAll(() => ProfileScreen());
            },
          ),
        ],
      ),
    );
  }
}
