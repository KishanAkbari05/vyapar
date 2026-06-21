// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import 'InvoiceScreen.dart';
//
// class CustomerModel {
//   final String id;
//   final String name;
//   final DateTime? createdAt;
//
//   CustomerModel({
//     required this.id,
//     required this.name,
//     required this.createdAt,
//   });
// }
//
// class CustomerController extends GetxController {
//   final RxString businessName = "Novexa Business".obs;
//   final RxString searchQuery = "".obs;
//
//   final TextEditingController customerController = TextEditingController();
//   final TextEditingController businessNameController = TextEditingController();
//
//   final RxList<CustomerModel> _allCustomers = [
//     CustomerModel(id: "CUS001", name: "Rahul Traders", createdAt: DateTime.now()),
//     CustomerModel(id: "CUS002", name: "Mahadev Enterprise", createdAt: DateTime.now()),
//     CustomerModel(id: "CUS003", name: "Shree Industries", createdAt: DateTime.now().subtract(const Duration(days: 1))),
//     CustomerModel(id: "CUS004", name: "Patel Sales", createdAt: DateTime.now().subtract(const Duration(days: 3))),
//   ].obs;
//
//   List<CustomerModel> get filteredCustomers {
//     if (searchQuery.isEmpty) {
//       return _allCustomers;
//     }
//     return _allCustomers
//         .where((customer) =>
//         customer.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
//         .toList();
//   }
//
//   int get totalCustomerCount => _allCustomers.length;
//
//   void addCustomer() {
//     final name = customerController.text.trim();
//     if (name.isEmpty) return;
//
//     _allCustomers.insert(
//       0,
//       CustomerModel(
//         id: "CUS${(_allCustomers.length + 1).toString().padLeft(3, '0')}",
//         name: name,
//         createdAt: DateTime.now(),
//       ),
//     );
//
//     customerController.clear();
//     Get.back();
//   }
//
//   void editCustomer(CustomerModel oldCustomer, String newName) {
//     if (newName.trim().isEmpty) return;
//     int index = _allCustomers.indexOf(oldCustomer);
//     if (index != -1) {
//       _allCustomers[index] = CustomerModel(
//         id: oldCustomer.id,
//         name: newName.trim(),
//         createdAt: oldCustomer.createdAt,
//       );
//     }
//     customerController.clear();
//     Get.back();
//   }
//
//   void updateBusinessName() {
//     final newName = businessNameController.text.trim();
//     if (newName.isNotEmpty) {
//       businessName.value = newName;
//     }
//     Get.back();
//   }
//
//   void deleteCustomer(CustomerModel customer) {
//     _allCustomers.remove(customer);
//   }
//
//   String getRelativeTimeString(DateTime? date) {
//     final safeDate = date ?? DateTime.now();
//
//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);
//     final yesterday = today.subtract(const Duration(days: 1));
//     final aDate = DateTime(safeDate.year, safeDate.month, safeDate.day);
//
//     if (aDate == today) {
//       return "Added Today";
//     } else if (aDate == yesterday) {
//       return "Added Yesterday";
//     } else {
//       return "Added ${safeDate.day}/${safeDate.month}/${safeDate.year}";
//     }
//   }
// }
//
// class DashboardScreen extends StatelessWidget {
//   DashboardScreen({super.key});
//
//   final CustomerController controller = Get.put(CustomerController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF8FAFC),
//       body: Column(
//         children: [
//           /// TOP HERO BANNER AREA WITH BUBBLES
//           Stack(
//             children: [
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xff1E40AF), Color(0xff3B82F6)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(32),
//                     bottomRight: Radius.circular(32),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Obx(
//                                 () => Text(
//                               controller.businessName.value,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.w800,
//                                 letterSpacing: -0.5,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Container(
//                           height: 40,
//                           width: 40,
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.15),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: IconButton(
//                             padding: EdgeInsets.zero,
//                             onPressed: () => _showEditBusinessDialog(),
//                             icon: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       "Customer Management Dashboard",
//                       style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13, fontWeight: FontWeight.w500),
//                     ),
//                     const SizedBox(height: 20),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Obx(() => _statCard(
//                             icon: Icons.group_rounded,
//                             title: "Total Registered",
//                             value: controller.totalCustomerCount.toString().padLeft(2, '0'),
//                           )),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: InkWell(
//                             onTap: () => _showAddCustomerDialog(),
//                             borderRadius: BorderRadius.circular(16),
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(16),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.06),
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 4),
//                                   )
//                                 ],
//                               ),
//                               child: const Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.person_add_alt_1_rounded, color: Color(0xff2563EB), size: 18),
//                                   SizedBox(width: 8),
//                                   Text(
//                                     "Add New",
//                                     style: TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 14),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 right: -25,
//                 top: -25,
//                 child: CircleAvatar(radius: 60, backgroundColor: Colors.white.withOpacity(0.05)),
//               ),
//               Positioned(
//                 left: -35,
//                 bottom: 10,
//                 child: CircleAvatar(radius: 50, backgroundColor: Colors.white.withOpacity(0.04)),
//               ),
//             ],
//           ),
//
//           /// MAIN WORKSPACE CONTAINER
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
//               child: Column(
//                 children: [
//                   /// HIGH-END PREMIUM SEARCH BAR
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: const Color(0xff0F172A).withOpacity(0.04),
//                           blurRadius: 12,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                       border: Border.all(color: const Color(0xffE2E8F0)),
//                     ),
//                     child: TextField(
//                       onChanged: (value) => controller.searchQuery.value = value,
//                       style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xff1E293B), fontSize: 14),
//                       decoration: InputDecoration(
//                         hintText: "Search records by name...",
//                         hintStyle: const TextStyle(color: Color(0xff94A3B8), fontSize: 14),
//                         prefixIcon: const Icon(Icons.search_rounded, color: Color(0xff2563EB), size: 20),
//                         suffixIcon: Obx(() => controller.searchQuery.isNotEmpty
//                             ? IconButton(
//                           icon: const Icon(Icons.cancel_rounded, color: Color(0xff94A3B8), size: 18),
//                           onPressed: () {
//                             controller.searchQuery.value = "";
//                             FocusManager.instance.primaryFocus?.unfocus();
//                           },
//                         )
//                             : const SizedBox.shrink()),
//                         border: InputBorder.none,
//                         contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   /// SECTION COMPACT COUNTER
//                   Row(
//                     children: [
//                       const Text(
//                         "Customers",
//                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
//                       ),
//                       const Spacer(),
//                       Obx(
//                             () => Container(
//                           height: 24,
//                           width: 24,
//                           decoration: const BoxDecoration(
//                             color: Color(0xffEFF6FF),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Center(
//                             child: Text(
//                               controller.filteredCustomers.length.toString(),
//                               style: const TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 12),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   /// STREAM CUSTOMER RECORDS LIST
//                   Expanded(
//                     child: Obx(() {
//                       final items = controller.filteredCustomers;
//                       if (items.isEmpty) {
//                         return Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.people_outline_rounded, size: 40, color: const Color(0xff94A3B8).withOpacity(0.5)),
//                               const SizedBox(height: 8),
//                               const Text("No matches located", style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500)),
//                             ],
//                           ),
//                         );
//                       }
//
//                       return ListView.builder(
//                         itemCount: items.length,
//                         padding: const EdgeInsets.only(bottom: 24),
//                         physics: const BouncingScrollPhysics(),
//                         itemBuilder: (context, index) {
//                           final customer = items[index];
//                           final initials = customer.name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();
//
//                           return Container(
//                             margin: const EdgeInsets.only(bottom: 10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(16),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: const Color(0xff0F172A).withOpacity(0.02),
//                                   blurRadius: 8,
//                                   offset: const Offset(0, 2),
//                                 )
//                               ],
//                               border: Border.all(color: const Color(0xffF1F5F9)),
//                             ),
//                             child: GestureDetector(
//                               // Place this inside your dashboard list tile's onTap configuration
//                               onTap: () => Get.to(() => InvoiceScreen(customerName: customer.name)),
//                               child: ListTile(
//                                 contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
//                                 leading: Container(
//                                   width: 44,
//                                   height: 44,
//                                   decoration: BoxDecoration(
//                                     color: const Color(0xff2563EB).withOpacity(0.08),
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: Center(
//                                     child: Text(
//                                       initials,
//                                       style: const TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 14),
//                                     ),
//                                   ),
//                                 ),
//                                 title: Text(
//                                   customer.name,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xff1E293B), fontSize: 15),
//                                 ),
//                                 subtitle: Text(
//                                   controller.getRelativeTimeString(customer.createdAt),
//                                   style: const TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w500, fontSize: 12),
//                                 ),
//
//                                 /// DIRECT VERTICAL ACTIONS
//                                 trailing: SizedBox(
//                                   height: 50,
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Expanded(
//                                         child: InkWell(
//                                           onTap: () => _showEditCustomerDialog(customer),
//                                           borderRadius: BorderRadius.circular(8),
//                                           child: const Padding(
//                                             padding: EdgeInsets.symmetric(horizontal: 6),
//                                             child: Icon(Icons.edit_outlined, color: Color(0xff475569), size: 18),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Expanded(
//                                         child: InkWell(
//                                           onTap: () => _showDeleteConfirmation(customer),
//                                           borderRadius: BorderRadius.circular(8),
//                                           child: const Padding(
//                                             padding: EdgeInsets.symmetric(horizontal: 6),
//                                             child: Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     }),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showDeleteConfirmation(CustomerModel customer) {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.all(24),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 height: 56,
//                 width: 56,
//                 decoration: const BoxDecoration(
//                   color: Color(0xffFEF2F2),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 28),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 "Delete Customer Profile?",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 "Are you sure you want to remove '${customer.name}'? This process cannot be undone.",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(color: Color(0xff64748B), fontSize: 14, height: 1.4),
//               ),
//               const SizedBox(height: 24),
//               Row(
//                 children: [
//                   Expanded(
//                     child: SizedBox(
//                       height: 48,
//                       child: OutlinedButton(
//                         onPressed: () => Get.back(),
//                         style: OutlinedButton.styleFrom(
//                           side: const BorderSide(color: Color(0xffE2E8F0)),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                         ),
//                         child: const Text(
//                           "Cancel",
//                           style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 15),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: SizedBox(
//                       height: 48,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           controller.deleteCustomer(customer);
//                           Get.back();
//                           Get.snackbar(
//                             "Customer deleted",
//                             "${customer.name} was removed.",
//                             snackPosition: SnackPosition.BOTTOM,
//                             backgroundColor: const Color(0xff1E293B),
//                             colorText: Colors.white,
//                             margin: const EdgeInsets.all(16),
//                             borderRadius: 12,
//                             duration: const Duration(seconds: 2),
//                             icon: const Padding(
//                               padding: EdgeInsets.only(left: 12.0),
//                               child: Icon(Icons.delete_outline_rounded, color: Color(0xff94A3B8), size: 20),
//                             ),
//                             boxShadows: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.06),
//                                 blurRadius: 16,
//                                 offset: const Offset(0, 4),
//                               ),
//                             ],
//                             mainButton: TextButton(
//                               onPressed: () {
//                                 if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
//                               },
//                               style: TextButton.styleFrom(
//                                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                               ),
//                               child: const Text(
//                                 "Dismiss",
//                                 style: TextStyle(
//                                   color: Color(0xff94A3B8),
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 13,
//                                 ),
//                               ),
//                             ),
//                             shouldIconPulse: false,
//                             dismissDirection: DismissDirection.horizontal,
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.redAccent,
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                         ),
//                         child: const Text(
//                           "Yes, Delete",
//                           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
//
//   static Widget _statCard({
//     required IconData icon,
//     required String title,
//     required String value,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.white.withOpacity(0.15)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 20),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   value,
//                   maxLines: 1,
//                   style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
//                 ),
//                 Text(
//                   title,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   /// UPGRADED WIDE POPUP DIALOG: EDIT BUSINESS NAME
//   void _showEditBusinessDialog() {
//     controller.businessNameController.text = controller.businessName.value;
//
//     Get.dialog(
//       Builder(
//           builder: (context) {
//             return Dialog(
//               elevation: 0,
//               insetPadding: EdgeInsets.zero, // Clears framework safe boundaries
//               backgroundColor: Colors.transparent,
//               child: Container(
//                 // Extended horizontal layout tracking
//                 width: MediaQuery.of(context).size.width * 0.88,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                     )
//                   ],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Business Identity",
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       "Modify displayed workplace workspace name global variables.",
//                       style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500),
//                     ),
//                     const SizedBox(height: 20),
//                     TextField(
//                       controller: controller.businessNameController,
//                       autofocus: true,
//                       style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
//                       decoration: InputDecoration(
//                         hintText: "Enter identity...",
//                         prefixIcon: const Icon(Icons.business_rounded, size: 20, color: Color(0xff64748B)),
//                         filled: true,
//                         fillColor: const Color(0xffF8FAFC),
//                         contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Color(0xffE2E8F0)),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: OutlinedButton(
//                               onPressed: () => Get.back(),
//                               style: OutlinedButton.styleFrom(
//                                 side: const BorderSide(color: Color(0xffE2E8F0)),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                               ),
//                               child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 controller.updateBusinessName();
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 elevation: 0,
//                                 backgroundColor: const Color(0xff2563EB),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                               ),
//                               child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }
//       ),
//     );
//   }
//
//   /// UPGRADED WIDE POPUP DIALOG: REGISTER NEW CUSTOMER
//   void _showAddCustomerDialog() {
//     controller.customerController.clear();
//
//     Get.dialog(
//       Builder(
//           builder: (context) {
//             return Dialog(
//               elevation: 0,
//               insetPadding: EdgeInsets.zero,
//               backgroundColor: Colors.transparent,
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.88,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                     )
//                   ],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           height: 36,
//                           width: 36,
//                           decoration: BoxDecoration(
//                             color: const Color(0xffEFF6FF),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: const Icon(Icons.person_add_alt_1_rounded, color: Color(0xff2563EB), size: 18),
//                         ),
//                         const SizedBox(width: 12),
//                         const Text(
//                           "Register Customer",
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     TextField(
//                       controller: controller.customerController,
//                       autofocus: true,
//                       style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
//                       decoration: InputDecoration(
//                         hintText: "e.g., Apex Tech Solutions",
//                         hintStyle: const TextStyle(color: Color(0xff94A3B8), fontWeight: FontWeight.w500, fontSize: 14),
//                         prefixIcon: const Icon(Icons.business_center_outlined, color: Color(0xff64748B), size: 20),
//                         filled: true,
//                         fillColor: const Color(0xffF8FAFC),
//                         contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Color(0xffE2E8F0)),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: OutlinedButton(
//                               onPressed: () => Get.back(),
//                               style: OutlinedButton.styleFrom(
//                                 side: const BorderSide(color: Color(0xffE2E8F0)),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                               ),
//                               child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: ElevatedButton(
//                               onPressed: controller.addCustomer,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xff2563EB),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                                 elevation: 0,
//                               ),
//                               child: const Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 16),
//                                   SizedBox(width: 6),
//                                   Text("Add", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)), // Changed to shorter compact text
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }
//       ),
//     );
//   }
//
//   /// UPGRADED WIDE POPUP DIALOG: EDIT CUSTOMER
//   void _showEditCustomerDialog(CustomerModel customer) {
//     controller.customerController.text = customer.name;
//
//     Get.dialog(
//       Builder(
//           builder: (context) {
//             return Dialog(
//               elevation: 0,
//               insetPadding: EdgeInsets.zero,
//               backgroundColor: Colors.transparent,
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.88,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                     )
//                   ],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                         "Modify Customer Name",
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3)
//                     ),
//                     const SizedBox(height: 16),
//                     TextField(
//                       controller: controller.customerController,
//                       autofocus: true,
//                       style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
//                       decoration: InputDecoration(
//                         filled: true,
//                         fillColor: const Color(0xffF8FAFC),
//                         contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//                         enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(color: Color(0xffE2E8F0))
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(color: Color(0xff2563EB), width: 1.5)
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: OutlinedButton(
//                               onPressed: () => Get.back(),
//                               style: OutlinedButton.styleFrom(
//                                 side: const BorderSide(color: Color(0xffE2E8F0)),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                               ),
//                               child: const Text("Cancel", style: TextStyle(color: Color(0xff475569), fontWeight: FontWeight.w700, fontSize: 14)),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: SizedBox(
//                             height: 46,
//                             child: ElevatedButton(
//                               onPressed: () => controller.editCustomer(customer, controller.customerController.text),
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: const Color(0xff2563EB),
//                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                                   elevation: 0
//                               ),
//                               child: const Text("Apply Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'InvoiceScreen.dart';

class CustomerModel {
  final String id;
  final String name;
  final DateTime? createdAt;

  CustomerModel({
    required this.id,
    required this.name,
    required this.createdAt,
  });
}

class CustomerController extends GetxController {
  final RxString businessName = "Novexa Business".obs;
  final RxString searchQuery = "".obs;

  final TextEditingController customerController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();

  final RxList<CustomerModel> _allCustomers = [
    CustomerModel(id: "CUS001", name: "Rahul Traders", createdAt: DateTime.now()),
    CustomerModel(id: "CUS002", name: "Mahadev Enterprise", createdAt: DateTime.now()),
    CustomerModel(id: "CUS003", name: "Shree Industries", createdAt: DateTime.now().subtract(const Duration(days: 1))),
    CustomerModel(id: "CUS004", name: "Patel Sales", createdAt: DateTime.now().subtract(const Duration(days: 3))),
  ].obs;

  List<CustomerModel> get filteredCustomers {
    if (searchQuery.isEmpty) {
      return _allCustomers;
    }
    return _allCustomers
        .where((customer) =>
        customer.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }

  int get totalCustomerCount => _allCustomers.length;

  void addCustomer() {
    final name = customerController.text.trim();
    if (name.isEmpty) return;

    _allCustomers.insert(
      0,
      CustomerModel(
        id: "CUS${(_allCustomers.length + 1).toString().padLeft(3, '0')}",
        name: name,
        createdAt: DateTime.now(),
      ),
    );

    customerController.clear();
    Get.back();
  }

  void editCustomer(CustomerModel oldCustomer, String newName) {
    if (newName.trim().isEmpty) return;
    int index = _allCustomers.indexOf(oldCustomer);
    if (index != -1) {
      _allCustomers[index] = CustomerModel(
        id: oldCustomer.id,
        name: newName.trim(),
        createdAt: oldCustomer.createdAt,
      );
    }
    customerController.clear();
    Get.back();
  }

  void updateBusinessName() {
    final newName = businessNameController.text.trim();
    if (newName.isNotEmpty) {
      businessName.value = newName;
    }
    Get.back();
  }

  void deleteCustomer(CustomerModel customer) {
    _allCustomers.remove(customer);
  }

  String getRelativeTimeString(DateTime? date) {
    final safeDate = date ?? DateTime.now();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final aDate = DateTime(safeDate.year, safeDate.month, safeDate.day);

    if (aDate == today) {
      return "Added Today";
    } else if (aDate == yesterday) {
      return "Added Yesterday";
    } else {
      return "Added ${safeDate.day}/${safeDate.month}/${safeDate.year}";
    }
  }
}

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final CustomerController controller = Get.put(CustomerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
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
                    Row(
                      children: [
                        Expanded(
                          child: Obx(
                                () => Text(
                              controller.businessName.value,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () => _showEditBusinessDialog(),
                            icon: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Customer Management Dashboard",
                      style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: Obx(() => _statCard(
                            icon: Icons.group_rounded,
                            title: "Total Registered",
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
                      const Text(
                        "Customers",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
                      ),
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
                          final initials = customer.name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();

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
                            child: GestureDetector(
                              // Passes live active business name globally directly onto Invoice Screen setup
                              onTap: () => Get.to(() => InvoiceScreen(
                                customerName: customer.name,
                                businessTitle: controller.businessName.value,
                              )),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                                leading: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: const Color(0xff2563EB).withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      initials,
                                      style: const TextStyle(color: Color(0xff2563EB), fontWeight: FontWeight.w700, fontSize: 14),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  customer.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xff1E293B), fontSize: 15),
                                ),
                                subtitle: Text(
                                  controller.getRelativeTimeString(customer.createdAt),
                                  style: const TextStyle(color: Color(0xff64748B), fontWeight: FontWeight.w500, fontSize: 12),
                                ),

                                /// DIRECT VERTICAL ACTIONS
                                trailing: SizedBox(
                                  height: 50,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => _showEditCustomerDialog(customer),
                                          borderRadius: BorderRadius.circular(8),
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 6),
                                            child: Icon(Icons.edit_outlined, color: Color(0xff475569), size: 18),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => _showDeleteConfirmation(customer),
                                          borderRadius: BorderRadius.circular(8),
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 6),
                                            child: Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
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

  /// UPGRADED WIDE POPUP DIALOG: EDIT BUSINESS NAME
  void _showEditBusinessDialog() {
    controller.businessNameController.text = controller.businessName.value;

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
                    const Text(
                      "Business Identity",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Modify displayed workplace workspace name global variables.",
                      style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: controller.businessNameController,
                      autofocus: true,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                      decoration: InputDecoration(
                        hintText: "Enter identity...",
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
                                controller.updateBusinessName();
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

  /// UPGRADED WIDE POPUP DIALOG: REGISTER NEW CUSTOMER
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
                        const Text(
                          "Register Customer",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
                        ),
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
                              onPressed: controller.addCustomer,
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

  /// UPGRADED WIDE POPUP DIALOG: EDIT CUSTOMER
  void _showEditCustomerDialog(CustomerModel customer) {
    controller.customerController.text = customer.name;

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
                    const Text(
                        "Modify Customer Name",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3)
                    ),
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

  void _showDeleteConfirmation(CustomerModel customer) {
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
              const Text(
                "Delete Customer Profile?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xff0F172A), letterSpacing: -0.3),
              ),
              const SizedBox(height: 8),
              Text(
                "Are you sure you want to remove '${customer.name}'? This process cannot be undone.",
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
                            "Customer deleted",
                            "${customer.name} was removed.",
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

