// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import '../controllers/invoice_controller.dart';
// import '../../../party/presentation/controllers/customer_controller.dart';
// import '../../../party/data/models/party_model.dart';
//
// class InvoiceScreen extends StatelessWidget {
//   final String customerName;
//   final String businessTitle;
//   final String? partyId;
//
//   final InvoiceController controller = Get.put(InvoiceController());
//   final CustomerController customerController = Get.find<CustomerController>();
//
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//
//   InvoiceScreen({super.key, required this.customerName, required this.businessTitle, this.partyId}) {
//     controller.clientNameController.text = customerName;
//     controller.currentBusinessTitle.value = businessTitle;
//   }
//
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2030),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color(0xff4F46E5),
//               onPrimary: Colors.white,
//               onSurface: Color(0xff1E293B),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) {
//       controller.invoiceDate.value = DateFormat('dd/MM/yyyy').format(picked);
//     }
//   }
//
//   void _showSaveShareBottomSheet(BuildContext context) {
//     final String pId = partyId ?? 'PTY001';
//
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(24),
//             topRight: Radius.circular(24),
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Save or Share Invoice",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
//             ),
//             const SizedBox(height: 6),
//             const Text(
//               "Choose whether to store this invoice PDF locally or share it via WhatsApp/other apps.",
//               style: TextStyle(fontSize: 13, color: Color(0xff64748B)),
//             ),
//             const SizedBox(height: 24),
//             Row(
//               children: [
//                 Expanded(
//                   child: InkWell(
//                     onTap: () {
//                       Get.back(); // close bottom sheet
//                       controller.savePdfLocally(pId);
//                     },
//                     borderRadius: BorderRadius.circular(16),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xffEFF6FF),
//                         borderRadius: BorderRadius.circular(16),
//                         border: Border.all(color: const Color(0xffBFDBFE)),
//                       ),
//                       child: const Column(
//                         children: [
//                           Icon(Icons.download_rounded, color: Color(0xff2563EB), size: 28),
//                           SizedBox(height: 8),
//                           Text("Save Locally", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xff1E40AF))),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: InkWell(
//                     onTap: () {
//                       Get.back(); // close bottom sheet
//                       controller.sharePdf(pId);
//                     },
//                     borderRadius: BorderRadius.circular(16),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xffECFDF5),
//                         borderRadius: BorderRadius.circular(16),
//                         border: Border.all(color: const Color(0xffA7F3D0)),
//                       ),
//                       child: const Column(
//                         children: [
//                           Icon(Icons.share_rounded, color: Color(0xff059669), size: 28),
//                           SizedBox(height: 8),
//                           Text("Share PDF", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xff065F46))),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             SizedBox(
//               width: double.infinity,
//               height: 48,
//               child: TextButton(
//                 onPressed: () => Get.back(),
//                 child: const Text("Cancel", style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xff64748B))),
//               ),
//             ),
//           ],
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: const Color(0xffF0F4F8),
//       appBar: AppBar(
//         iconTheme: const IconThemeData(color: Colors.white),
//         title: const Text("Generate Invoice", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
//         backgroundColor: Colors.indigo.shade700,
//         elevation: 0,
//         centerTitle: true,
//       ),
//       endDrawer: _buildSidebarForm(context),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               /// MAIN BILL CONTAINER WITH PREMIUM ELEVATION
//               Expanded(
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.teal.shade200, width: 1),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xff0F172A).withOpacity(0.03),
//                         blurRadius: 16,
//                         offset: const Offset(0, 8),
//                       )
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       /// HEADER STATIONARY AREA
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.only(top: 13, bottom: 13),
//                         decoration: BoxDecoration(
//                           color: const Color(0xffF8FAFC),
//                           borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//                           border: Border(bottom: BorderSide(color: Colors.teal.shade100, width: 1)),
//                         ),
//                         child: Obx(() {
//                           bool isGujarati = controller.selectedLanguage.value == "Gujarati";
//                           return Column(
//                             children: [
//                               Text(
//                                 isGujarati ? "શ્રી ગણેશાય નમઃ" : "|| Shree Ganeshay Namah ||",
//                                 style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.5),
//                               ),
//                               const SizedBox(height: 7),
//                               Text(
//                                 controller.currentBusinessTitle.value,
//                                 textAlign: TextAlign.center,
//                                 style: const TextStyle(color: Color(0xff065F46), fontWeight: FontWeight.w800, fontSize: 20, letterSpacing: 1),
//                               ),
//                             ],
//                           );
//                         }),
//                       ),
//
//                       /// METADATA CONTROLS CARD LAYER (60/40 Split Layout)
//                       IntrinsicHeight(
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             /// PARTY NAME SEARCHABLE DROPDOWN
//                             Expanded(
//                               flex: 6,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(12.0),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     const Row(
//                                       children: [
//                                         Text("PARTY (M/S)", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B), letterSpacing: 0.5)),
//                                         SizedBox(width: 4),
//                                         Icon(Icons.arrow_drop_down_circle_outlined, size: 12, color: Color(0xff2563EB)),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Expanded(
//                                       child: Autocomplete<PartyModel>(
//                                         displayStringForOption: (PartyModel option) => option.partyName,
//                                         initialValue: TextEditingValue(text: controller.clientNameController.text),
//                                         optionsBuilder: (TextEditingValue textEditingValue) {
//                                           controller.clientNameController.text = textEditingValue.text;
//                                           if (textEditingValue.text.isEmpty) {
//                                             return customerController.filteredCustomers;
//                                           }
//                                           return customerController.filteredCustomers.where((PartyModel option) {
//                                             return option.partyName.toLowerCase().contains(textEditingValue.text.toLowerCase());
//                                           });
//                                         },
//                                         onSelected: (PartyModel selection) {
//                                           controller.clientNameController.text = selection.partyName;
//                                           FocusManager.instance.primaryFocus?.unfocus();
//                                         },
//                                         fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
//                                           if (textEditingController.text != controller.clientNameController.text) {
//                                             textEditingController.text = controller.clientNameController.text;
//                                           }
//                                           return TextField(
//                                             controller: textEditingController,
//                                             focusNode: focusNode,
//                                             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
//                                             maxLines: 1,
//                                             decoration: const InputDecoration(
//                                               hintText: "Type or select party...",
//                                               hintStyle: TextStyle(color: Color(0xff94A3B8), fontSize: 13),
//                                               border: InputBorder.none,
//                                               isDense: true,
//                                               contentPadding: EdgeInsets.zero,
//                                             ),
//                                           );
//                                         },
//                                         optionsViewBuilder: (context, onSelected, options) {
//                                           return Align(
//                                             alignment: Alignment.topLeft,
//                                             child: Material(
//                                               elevation: 4,
//                                               borderRadius: BorderRadius.circular(12),
//                                               color: Colors.white,
//                                               child: Container(
//                                                 width: MediaQuery.of(context).size.width * 0.52,
//                                                 height: 200,
//                                                 decoration: BoxDecoration(
//                                                   borderRadius: BorderRadius.circular(12),
//                                                   border: Border.all(color: const Color(0xffE2E8F0)),
//                                                 ),
//                                                 child: ListView.builder(
//                                                   padding: EdgeInsets.zero,
//                                                   shrinkWrap: true,
//                                                   itemCount: options.length,
//                                                   itemBuilder: (BuildContext context, int index) {
//                                                     final PartyModel option = options.elementAt(index);
//                                                     return InkWell(
//                                                       onTap: () => onSelected(option),
//                                                       child: Container(
//                                                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                                                         child: Text(
//                                                           option.partyName,
//                                                           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xff1E293B)),
//                                                         ),
//                                                       ),
//                                                     );
//                                                   },
//                                                 ),
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             VerticalDivider(color: Colors.teal.shade500, thickness: 1, width: 0),
//
//                             /// INVOICE NUMBER & SYSTEM DATE TRACK
//                             Expanded(
//                               flex: 4,
//                               child: Container(
//                                 color: const Color(0xffF8FAFC),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                       child: Row(
//                                         children: [
//                                           const Text("INV NO: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
//                                           const SizedBox(width: 4),
//                                           Expanded(
//                                             child: TextField(
//                                               keyboardType: TextInputType.number,
//                                               controller: controller.invoiceNoController,
//                                               style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.redAccent),
//                                               decoration: const InputDecoration(
//                                                   hintText: "Enter No.",
//                                                   hintStyle: TextStyle(color: Color(0xff94A3B8), fontSize: 12, fontWeight: FontWeight.w500),
//                                                   border: InputBorder.none,
//                                                   isDense: true,
//                                                   contentPadding: EdgeInsets.zero
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     Divider(color: Colors.teal.shade100, thickness: 1, height: 0),
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                       child: InkWell(
//                                         onTap: () => _selectDate(context),
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             const Text("DATE: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
//                                             const SizedBox(width: 4),
//                                             Obx(() => Text(
//                                                 controller.invoiceDate.value,
//                                                 style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xff1E293B))
//                                             )),
//                                             const SizedBox(width: 4),
//                                             const Icon(Icons.calendar_today, size: 10, color: Color(0xff2563EB)),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       /// DATA GRID HEADERS
//                       Container(
//                         decoration: BoxDecoration(
//                           color: Colors.teal,
//                           border: Border.symmetric(horizontal: BorderSide(
//                               color: Colors.teal.shade400,
//                               width: 1
//                           )),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 10),
//                         child: Obx(() {
//                           bool isGujarati = controller.selectedLanguage.value == "Gujarati";
//                           return Row(
//                             children: [
//                               _buildGridHeaderCell(isGujarati ? "ક્રમ" : "No.", flex: 0.8),
//                               _buildGridHeaderCell(isGujarati ? "વિગત" : "Particular", flex: 3.2),
//                               _buildGridHeaderCell(isGujarati ? "જોડી" : "Jodi", flex: 1.0),
//                               _buildGridHeaderCell(isGujarati ? "બોક્સ" : "Box", flex: 1.0),
//                               _buildGridHeaderCell(isGujarati ? "કુલ જોડી" : "Total", flex: 1.8),
//                               _buildGridHeaderCell(isGujarati ? "ભાવ" : "Rate", flex: 1.4),
//                               _buildGridHeaderCell(isGujarati ? "રકમ" : "Amount", flex: 1.8, hasRightBorder: false),
//                             ],
//                           );
//                         }),
//                       ),
//
//                       /// DYNAMIC SCROLLABLE DATA ROWS
//                       Expanded(
//                         child: Obx(() {
//                           if (controller.invoiceItems.isEmpty) {
//                             return Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.receipt_long_outlined, size: 36, color: const Color(0xff065F46).withOpacity(0.4)),
//                                   const SizedBox(height: 8),
//                                   const Text("No items added yet", style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500)),
//                                 ],
//                               ),
//                             );
//                           }
//                           return ListView.builder(
//                             itemCount: controller.invoiceItems.length,
//                             physics: const BouncingScrollPhysics(),
//                             itemBuilder: (context, index) {
//                               final item = controller.invoiceItems[index];
//                               final bool isEven = index % 2 == 0;
//
//                               return Container(
//                                 decoration: BoxDecoration(
//                                   color: isEven ? Colors.white : const Color(0xffF8FAFC),
//                                   border: const Border(bottom: BorderSide(color: Color(0xffF1F5F9), width: 1)),
//                                 ),
//                                 child: IntrinsicHeight(
//                                   child: Row(
//                                     children: [
//                                       _buildGridDataCell("${index + 1}", flex: 0.8),
//                                       Expanded(
//                                         flex: 32,
//                                         child: Container(
//                                           alignment: Alignment.centerLeft,
//                                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
//                                           decoration: const BoxDecoration(
//                                             border: Border(right: BorderSide(color: Color(0xffF1F5F9), width: 1)),
//                                           ),
//                                           child: Text(
//                                             item.particular,
//                                             style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12, color: Color(0xff1E293B), height: 1.3),
//                                           ),
//                                         ),
//                                       ),
//                                       _buildGridDataCell("${item.jodi}", flex: 1.0),
//                                       _buildGridDataCell("${item.box}", flex: 1.0),
//                                       _buildGridDataCell("${item.jodiTotal}", flex: 1.8),
//                                       _buildGridDataCell(controller.formatNumber(item.rate), flex: 1.4),
//                                       _buildGridDataCell(controller.formatNumber(item.totalAmount), flex: 1.8, hasRightBorder: false),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         }),
//                       ),
//
//                       /// GRAND TOTAL SUMMARY FOOTER
//                       Container(
//                         decoration: const BoxDecoration(
//                           color: Color(0xffF8FAFC),
//                           borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
//                           border: Border(top: BorderSide(color: Color(0xffE2E8F0), width: 1)),
//                         ),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               flex: 65,
//                               child: Container(
//                                 alignment: Alignment.centerRight,
//                                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                                 decoration: const BoxDecoration(
//                                   border: Border(right: BorderSide(color: Color(0xffE2E8F0), width: 1)),
//                                 ),
//                                 child: Obx(() {
//                                   bool isGujarati = controller.selectedLanguage.value == "Gujarati";
//                                   return Text(
//                                     isGujarati ? "કુલ રકમ (Grand Total) :" : "Grand Total :",
//                                     style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xff0F172A), fontSize: 13),
//                                   );
//                                 }),
//                               ),
//                             ),
//                             Expanded(
//                               flex: 35,
//                               child: Container(
//                                 alignment: Alignment.center,
//                                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                                 child: Obx(() => FittedBox(
//                                   fit: BoxFit.scaleDown,
//                                   child: Text(
//                                     "₹${controller.formatNumber(controller.grandTotal)}",
//                                     style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xff4F46E5), fontSize: 14),
//                                   ),
//                                 )),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 10),
//
//               /// BOTTOM APP CONTROL SYSTEMS
//               Row(
//                 children: [
//                   Container(
//                     height: 48,
//                     width: 48,
//                     margin: const EdgeInsets.only(right: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: const Color(0xffE2E8F0)),
//                     ),
//                     child: IconButton(
//                       icon: const Icon(Icons.translate_rounded, color: Color(0xff4F46E5), size: 20),
//                       onPressed: () {
//                         controller.toggleLanguage();
//                         Get.snackbar(
//                           "Language Swapped",
//                           "Display transformed to ${controller.selectedLanguage.value}",
//                           snackPosition: SnackPosition.BOTTOM,
//                           backgroundColor: const Color(0xff065F46),
//                           colorText: Colors.white,
//                           duration: const Duration(milliseconds: 1000),
//                           margin: const EdgeInsets.all(16),
//                         );
//                       },
//                     ),
//                   ),
//
//                   Expanded(
//                     child: SizedBox(
//                       height: 48,
//                       child: ElevatedButton.icon(
//                         onPressed: () => _showSaveShareBottomSheet(context),
//                         icon: const Icon(Icons.save_alt_rounded, size: 16),
//                         label: const Text("SAVE / SHARE", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, letterSpacing: 0.2)),
//                         style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff334155), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: SizedBox(
//                       height: 48,
//                       child: ElevatedButton.icon(
//                         onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
//                         icon: const Icon(Icons.add_rounded, size: 18),
//                         label: const Text("ADD ITEM", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, letterSpacing: 0.2)),
//                         style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// SIDE DRAWER FORM SHEET
//   Widget _buildSidebarForm(BuildContext context) {
//     return Drawer(
//       width: MediaQuery.of(context).size.width * 0.82,
//       backgroundColor: Colors.white,
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(color: const Color(0xffEEF2F6), borderRadius: BorderRadius.circular(8)),
//                     child: const Icon(Icons.playlist_add_rounded, color: Color(0xff4F46E5), size: 20),
//                   ),
//                   const SizedBox(width: 10),
//                   const Text("Add Ledger Item", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xff0F172A))),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               _buildFormTextField(controller.particularController, "Particular Description", Icons.description_outlined),
//               _buildFormTextField(controller.jodiController, "Jodi Count", Icons.layers_outlined, isNumeric: true),
//               _buildFormTextField(controller.boxController, "Box Count", Icons.inventory_2_outlined, isNumeric: true),
//               _buildFormTextField(controller.rateController, "Rate Per Unit (₹)", Icons.payments_outlined, isNumeric: true),
//               const Spacer(),
//               SizedBox(
//                 width: double.infinity,
//                 height: 48,
//                 child: ElevatedButton(
//                   onPressed: () => controller.addItemRow(),
//                   style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
//                   child: const Text("Append to Invoice", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFormTextField(TextEditingController textController, String label, IconData icon, {bool isNumeric = false}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xff475569))),
//           const SizedBox(height: 6),
//           TextField(
//             controller: textController,
//             keyboardType: isNumeric ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
//             style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xff1E293B)),
//             decoration: InputDecoration(
//               prefixIcon: Icon(icon, size: 16, color: const Color(0xff64748B)),
//               filled: true,
//               fillColor: const Color(0xffF8FAFC),
//               contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//               enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xffE2E8F0))),
//               focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xff4F46E5), width: 1.5)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   static Widget _buildGridHeaderCell(String label, {required double flex, bool hasRightBorder = true}) {
//     return Expanded(
//       flex: (flex * 10).toInt(),
//       child: Container(
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: hasRightBorder ? const Border(right: BorderSide(color: Colors.white24, width: 0.8)) : null,
//         ),
//         child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11, color: Colors.white)),
//       ),
//     );
//   }
//
//   static Widget _buildGridDataCell(String value, {required double flex, bool hasRightBorder = true}) {
//     return Expanded(
//       flex: (flex * 10).toInt(),
//       child: Container(
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: hasRightBorder ? const Border(right: BorderSide(color: Color(0xffF1F5F9), width: 1)) : null,
//         ),
//         child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 11, color: Color(0xff475569))),
//       ),
//     );
//   }
// }
//
//
//
//
//

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/invoice_controller.dart';
import '../../../party/presentation/controllers/customer_controller.dart';
import '../../../party/data/models/party_model.dart';

class InvoiceScreen extends StatelessWidget {
  final String customerName;
  final String businessTitle;
  final String? partyId;

  final InvoiceController controller = Get.put(InvoiceController());
  final CustomerController customerController = Get.find<CustomerController>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  InvoiceScreen({super.key, required this.customerName, required this.businessTitle, this.partyId}) {
    controller.clientNameController.text = customerName;
    controller.currentBusinessTitle.value = businessTitle;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xff4F46E5),
              onPrimary: Colors.white,
              onSurface: Color(0xff1E293B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.invoiceDate.value = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  void _showSaveShareBottomSheet(BuildContext context) {
    final String pId = partyId ?? 'PTY001';

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Save or Share Invoice",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xff0F172A)),
            ),
            const SizedBox(height: 6),
            const Text(
              "Choose whether to store this invoice PDF locally or share it via WhatsApp/other apps.",
              style: TextStyle(fontSize: 13, color: Color(0xff64748B)),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Get.back();
                      controller.savePdfLocally(pId);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xffEFF6FF),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xffBFDBFE)),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.download_rounded, color: Color(0xff2563EB), size: 28),
                          SizedBox(height: 8),
                          Text("Save Locally", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xff1E40AF))),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Get.back();
                      controller.sharePdf(pId);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xffECFDF5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xffA7F3D0)),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.share_rounded, color: Color(0xff059669), size: 28),
                          SizedBox(height: 8),
                          Text("Share PDF", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xff065F46))),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: TextButton(
                onPressed: () => Get.back(),
                child: const Text("Cancel", style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xff64748B))),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Issue #2: Protect from accidental back navigation losing full form state
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (controller.invoiceItems.isEmpty) {
          Get.back();
          return;
        }
        final shouldPop = await Get.dialog<bool>(
          AlertDialog(
            title: const Text("Discard Invoice?"),
            content: const Text("You will lose all added items if you go back now."),
            actions: [
              TextButton(onPressed: () => Get.back(result: false), child: const Text("Keep Editing")),
              TextButton(
                onPressed: () {
                  Get.back(result: true);
                  controller.clearFormState();
                },
                child: const Text("Discard", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
        if (shouldPop == true) {
          Get.back();
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xffF0F4F8),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text("Generate Invoice", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
          backgroundColor: Colors.indigo.shade700,
          elevation: 0,
          centerTitle: true,
        ),
        endDrawer: _buildSidebarForm(context),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.teal.shade200, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xff0F172A).withOpacity(0.03),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            color: const Color(0xffF8FAFC),
                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                            border: Border(bottom: BorderSide(color: Colors.teal.shade100, width: 1)),
                          ),
                          child: Obx(() {
                            bool isGujarati = controller.selectedLanguage.value == "Gujarati";
                            return Column(
                              children: [
                                Text(
                                  isGujarati ? "શ્રી ગણેશાય નમઃ" : "|| Shree Ganeshay Namah ||",
                                  style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.5),
                                ),
                                const SizedBox(height: 7),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    controller.currentBusinessTitle.value,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(color: Color(0xff065F46), fontWeight: FontWeight.w800, fontSize: 20, letterSpacing: 1),
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),

                        // Issue #1: Fixed right side column formatting & constraints to eliminate pixel layout errors
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 6,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Row(
                                        children: [
                                          Text("PARTY (M/S)", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B), letterSpacing: 0.5)),
                                          SizedBox(width: 4),
                                          Icon(Icons.arrow_drop_down_circle_outlined, size: 12, color: Color(0xff2563EB)),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Expanded(
                                        child: Autocomplete<PartyModel>(
                                          displayStringForOption: (PartyModel option) => option.partyName,
                                          initialValue: TextEditingValue(text: controller.clientNameController.text),
                                          optionsBuilder: (TextEditingValue textEditingValue) {
                                            controller.clientNameController.text = textEditingValue.text;
                                            if (textEditingValue.text.isEmpty) {
                                              return customerController.filteredCustomers;
                                            }
                                            return customerController.filteredCustomers.where((PartyModel option) {
                                              return option.partyName.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                            });
                                          },
                                          onSelected: (PartyModel selection) {
                                            controller.clientNameController.text = selection.partyName;
                                            FocusManager.instance.primaryFocus?.unfocus();
                                          },
                                          fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                            if (textEditingController.text != controller.clientNameController.text) {
                                              textEditingController.text = controller.clientNameController.text;
                                            }
                                            return TextField(
                                              controller: textEditingController,
                                              focusNode: focusNode,
                                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                                              maxLines: 1,
                                              decoration: const InputDecoration(
                                                hintText: "Type or select party...",
                                                hintStyle: TextStyle(color: Color(0xff94A3B8), fontSize: 13),
                                                border: InputBorder.none,
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,
                                              ),
                                            );
                                          },
                                          optionsViewBuilder: (context, onSelected, options) {
                                            return Align(
                                              alignment: Alignment.topLeft,
                                              child: Material(
                                                elevation: 4,
                                                borderRadius: BorderRadius.circular(12),
                                                color: Colors.white,
                                                child: Container(
                                                  width: MediaQuery.of(context).size.width * 0.52,
                                                  height: 200,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(12),
                                                    border: Border.all(color: const Color(0xffE2E8F0)),
                                                  ),
                                                  child: ListView.builder(
                                                    padding: EdgeInsets.zero,
                                                    shrinkWrap: true,
                                                    itemCount: options.length,
                                                    itemBuilder: (BuildContext context, int index) {
                                                      final PartyModel option = options.elementAt(index);
                                                      return InkWell(
                                                        onTap: () => onSelected(option),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                                          child: Text(
                                                            option.partyName,
                                                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xff1E293B)),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              VerticalDivider(color: Colors.teal.shade500, thickness: 1, width: 0),
                              Expanded(
                                flex: 4,
                                child: Container(
                                  color: const Color(0xffF8FAFC),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                        child: Row(
                                          children: [
                                            const Text("INV NO: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
                                            const SizedBox(width: 2),
                                            Expanded(
                                              child: TextField(
                                                keyboardType: TextInputType.number,
                                                controller: controller.invoiceNoController,
                                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.redAccent),
                                                decoration: const InputDecoration(
                                                    hintText: "No.",
                                                    hintStyle: TextStyle(color: Color(0xff94A3B8), fontSize: 11, fontWeight: FontWeight.w500),
                                                    border: InputBorder.none,
                                                    isDense: true,
                                                    contentPadding: EdgeInsets.zero
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(color: Colors.teal.shade100, thickness: 1, height: 0),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                        child: InkWell(
                                          onTap: () => _selectDate(context),
                                          child: Row(
                                            children: [
                                              const Text("DATE: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
                                              const SizedBox(width: 2),
                                              Expanded(
                                                child: Obx(() => FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  alignment: Alignment.centerLeft,
                                                  child: Text(
                                                      controller.invoiceDate.value,
                                                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xff1E293B))
                                                  ),
                                                )),
                                              ),
                                              const Icon(Icons.calendar_today, size: 10, color: Color(0xff2563EB)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.teal,
                            border: Border.symmetric(horizontal: BorderSide(color: Colors.teal.shade400, width: 1)),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Obx(() {
                            bool isGujarati = controller.selectedLanguage.value == "Gujarati";
                            return Row(
                              children: [
                                _buildGridHeaderCell(isGujarati ? "ક્રમ" : "No.", flex: 0.8),
                                _buildGridHeaderCell(isGujarati ? "વિગત" : "Particular", flex: 3.2),
                                _buildGridHeaderCell(isGujarati ? "જોડી" : "Jodi", flex: 1.0),
                                _buildGridHeaderCell(isGujarati ? "બોક્સ" : "Box", flex: 1.0),
                                _buildGridHeaderCell(isGujarati ? "કુલ જોડી" : "Total", flex: 1.8),
                                _buildGridHeaderCell(isGujarati ? "ભાવ" : "Rate", flex: 1.4),
                                _buildGridHeaderCell(isGujarati ? "રકમ" : "Amount", flex: 1.8, hasRightBorder: false),
                              ],
                            );
                          }),
                        ),

                        Expanded(
                          child: Obx(() {
                            if (controller.invoiceItems.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.receipt_long_outlined, size: 36, color: const Color(0xff065F46).withOpacity(0.4)),
                                    const SizedBox(height: 8),
                                    const Text("No items added yet", style: TextStyle(color: Color(0xff64748B), fontSize: 13, fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              );
                            }
                            return ListView.builder(
                              itemCount: controller.invoiceItems.length,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                final item = controller.invoiceItems[index];
                                final bool isEven = index % 2 == 0;

                                return Container(
                                  decoration: BoxDecoration(
                                    color: isEven ? Colors.white : const Color(0xffF8FAFC),
                                    border: const Border(bottom: BorderSide(color: Color(0xffF1F5F9), width: 1)),
                                  ),
                                  child: IntrinsicHeight(
                                    child: Row(
                                      children: [
                                        _buildGridDataCell("${index + 1}", flex: 0.8),
                                        Expanded(
                                          flex: 32,
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                                            decoration: const BoxDecoration(
                                              border: Border(right: BorderSide(color: Color(0xffF1F5F9), width: 1)),
                                            ),
                                            child: Text(
                                              item.particular,
                                              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12, color: Color(0xff1E293B), height: 1.3),
                                            ),
                                          ),
                                        ),
                                        _buildGridDataCell("${item.jodi}", flex: 1.0),
                                        _buildGridDataCell("${item.box}", flex: 1.0),
                                        _buildGridDataCell("${item.jodiTotal}", flex: 1.8),
                                        _buildGridDataCell(controller.formatNumber(item.rate), flex: 1.4),
                                        _buildGridDataCell(controller.formatNumber(item.totalAmount), flex: 1.8, hasRightBorder: false),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          }),
                        ),

                        Container(
                          decoration: const BoxDecoration(
                            color: Color(0xffF8FAFC),
                            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                            border: Border(top: BorderSide(color: Color(0xffE2E8F0), width: 1)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 65,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                  decoration: const BoxDecoration(
                                    border: Border(right: BorderSide(color: Color(0xffE2E8F0), width: 1)),
                                  ),
                                  child: Obx(() {
                                    bool isGujarati = controller.selectedLanguage.value == "Gujarati";
                                    return Text(
                                      isGujarati ? "કુલ રકમ (Grand Total) :" : "Grand Total :",
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xff0F172A), fontSize: 13),
                                    );
                                  }),
                                ),
                              ),
                              Expanded(
                                flex: 35,
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Obx(() => FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      "₹${controller.formatNumber(controller.grandTotal)}",
                                      style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xff4F46E5), fontSize: 14),
                                    ),
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xffE2E8F0)),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.translate_rounded, color: Color(0xff4F46E5), size: 20),
                        onPressed: () {
                          controller.toggleLanguage();
                          Get.snackbar(
                            "Language Swapped",
                            "Display transformed to ${controller.selectedLanguage.value}",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: const Color(0xff065F46),
                            colorText: Colors.white,
                            duration: const Duration(milliseconds: 1000),
                            margin: const EdgeInsets.all(16),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () => _showSaveShareBottomSheet(context),
                          icon: const Icon(Icons.save_alt_rounded, size: 16),
                          label: const Text("SAVE / SHARE", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, letterSpacing: 0.2)),
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff334155), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text("ADD ITEM", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, letterSpacing: 0.2)),
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSidebarForm(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.82,
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: const Color(0xffEEF2F6), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.playlist_add_rounded, color: Color(0xff4F46E5), size: 20),
                  ),
                  const SizedBox(width: 10),
                  const Text("Add Ledger Item", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xff0F172A))),
                ],
              ),
              const SizedBox(height: 20),
              _buildFormTextField(controller.particularController, "Particular Description", Icons.description_outlined),
              _buildFormTextField(controller.jodiController, "Jodi Count", Icons.layers_outlined, isNumeric: true),
              _buildFormTextField(controller.boxController, "Box Count", Icons.inventory_2_outlined, isNumeric: true),
              _buildFormTextField(controller.rateController, "Rate Per Unit (₹)", Icons.payments_outlined, isNumeric: true),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => controller.addItemRow(),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
                  child: const Text("Append to Invoice", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormTextField(TextEditingController textController, String label, IconData icon, {bool isNumeric = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xff475569))),
          const SizedBox(height: 6),
          TextField(
            controller: textController,
            keyboardType: isNumeric ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xff1E293B)),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, size: 16, color: const Color(0xff64748B)),
              filled: true,
              fillColor: const Color(0xffF8FAFC),
              contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xffE2E8F0))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xff4F46E5), width: 1.5)),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildGridHeaderCell(String label, {required double flex, bool hasRightBorder = true}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: hasRightBorder ? const Border(right: BorderSide(color: Colors.white24, width: 0.8)) : null,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11, color: Colors.white)),
        ),
      ),
    );
  }

  static Widget _buildGridDataCell(String value, {required double flex, bool hasRightBorder = true}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: hasRightBorder ? const Border(right: BorderSide(color: Color(0xffF1F5F9), width: 1)) : null,
        ),
        child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 11, color: Color(0xff475569))),
      ),
    );
  }
}