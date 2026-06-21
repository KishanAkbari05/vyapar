// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'Customers.dart';
//
// class PartyEntryListPage extends StatelessWidget {
//   final CustomerLedger customer;
//   final controller = Get.find<TransactionController>();
//
//   PartyEntryListPage({Key? key, required this.customer}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FA),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         surfaceTintColor: Colors.transparent,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1A1A1A), size: 16),
//           onPressed: () => Get.back(),
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               customer.customerName,
//               style: const TextStyle(color: Color(0xFF1A1A1A), fontSize: 16, fontWeight: FontWeight.w700),
//             ),
//             const SizedBox(height: 2),
//             const Text(
//               'Statement Entries Ledger',
//               style: TextStyle(color: Color(0xFF7A7A7A), fontSize: 11, fontWeight: FontWeight.w500),
//             ),
//           ],
//         ),
//         centerTitle: false,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(color: const Color(0xFFEFEFEF), height: 1),
//         ),
//       ),
//       body: Column(
//         children: [
//           _buildPartySummaryHeaderCard(),
//           Expanded(child: _buildEntriesListView()),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomEntryActionBar(context),
//     );
//   }
//
//   Widget _buildPartySummaryHeaderCard() {
//     return Obx(() {
//       final balance = customer.finalAmount;
//       final isGot = balance >= 0;
//       final primaryColor = isGot ? const Color(0xFF00A389) : const Color(0xFFE0533C);
//       final surfaceColor = isGot ? const Color(0xFFE6F6F4) : const Color(0xFFFDF2F0);
//
//       return Container(
//         width: double.infinity,
//         margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFF1A1A1A).withOpacity(0.02),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           border: Border.all(color: const Color(0xFFEFEFEF)),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'NET ACCOUNT POSITION',
//                   style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF8A8A8A), letterSpacing: 0.6),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   '₹${balance.abs().toStringAsFixed(2)}',
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: primaryColor, letterSpacing: -0.5),
//                 ),
//               ],
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: surfaceColor,
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: primaryColor.withOpacity(0.1), width: 1),
//               ),
//               child: Text(
//                 isGot ? 'YOU GOT' : 'YOU GIVE',
//                 style: TextStyle(color: primaryColor, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.3),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
//
//   Widget _buildEntriesListView() {
//     return Obx(() {
//       final entries = customer.entries;
//       if (entries.isEmpty) {
//         return const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.receipt_long_rounded, size: 36, color: Color(0xFFD0D0D0)),
//               SizedBox(height: 12),
//               Text(
//                 'No active ledger transactions logged.',
//                 style: TextStyle(color: Color(0xFF7A7A7A), fontSize: 13, fontWeight: FontWeight.w500),
//               ),
//             ],
//           ),
//         );
//       }
//
//       return ListView.builder(
//         itemCount: entries.length,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         itemBuilder: (context, index) {
//           final entry = entries[index];
//           final isGot = entry.type == 'got';
//           final primaryColor = isGot ? const Color(0xFF00A389) : const Color(0xFFE0533C);
//           final backgroundTint = isGot ? const Color(0xFFE6F6F4) : const Color(0xFFFDF2F0);
//
//           final String createdByName = "System";
//           final String firstLetter = createdByName.isNotEmpty ? createdByName[0].toUpperCase() : "S";
//           final bool hasAttachments = entry.hasPdf || entry.hasImage;
//
//           return Container(
//             margin: const EdgeInsets.only(bottom: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: const Color(0xFFEFEFEF)),
//               boxShadow: [
//                 BoxShadow(
//                   color: const Color(0xFF1A1A1A).withOpacity(0.01),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: InkWell(
//               onLongPress: () => controller.deleteTransaction(customer, entry),
//               borderRadius: BorderRadius.circular(14),
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16, vertical: hasAttachments ? 16 : 14),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // ROW 1: Main Ledger Entry Info
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         // Minimal Micro Directional Arrow Indicator Circle
//                         Container(
//                           width: 28,
//                           height: 28,
//                           decoration: BoxDecoration(
//                             color: backgroundTint,
//                             shape: BoxShape.circle,
//                             border: Border.all(color: primaryColor.withOpacity(0.15), width: 1),
//                           ),
//                           child: Icon(
//                             isGot ? Icons.south_west_rounded : Icons.north_east_rounded,
//                             size: 13,
//                             color: primaryColor,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//
//                         // Transaction Description Note
//                         Expanded(
//                           child: Text(
//                             entry.desc.isEmpty ? 'No transaction notes' : entry.desc,
//                             style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF1A1A1A)),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//
//                         // Valuation Metrics
//                         Text(
//                           '${isGot ? "+" : "-"} ₹${entry.amount.toStringAsFixed(2)}',
//                           style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: primaryColor, letterSpacing: -0.2),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     // ROW 2: Context Meta Row (Date, Creator Info & Payment Mode)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         // Left Section: Date and Creator Profile Meta
//                         Row(
//                           children: [
//                             Text(
//                               DateFormat('dd MMM yyyy').format(entry.date),
//                               style: const TextStyle(color: Color(0xFF8A94A6), fontSize: 11, fontWeight: FontWeight.w500),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFD0D0D0), shape: BoxShape.circle)),
//                             const SizedBox(width: 8),
//
//                             // Creator Initials Micro-Badge
//                             Container(
//                               width: 16,
//                               height: 16,
//                               alignment: Alignment.center,
//                               decoration: const BoxDecoration(color: Color(0xFFE9ECF0), shape: BoxShape.circle),
//                               child: Text(
//                                 firstLetter,
//                                 style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF4A5568)),
//                               ),
//                             ),
//                             const SizedBox(width: 5),
//                             Text(
//                               createdByName,
//                               style: const TextStyle(color: Color(0xFF64748B), fontSize: 11, fontWeight: FontWeight.w500),
//                             ),
//                           ],
//                         ),
//
//                         // Right Section: Payment Mode Indicator Label
//                         Text(
//                           entry.paymentMode.toUpperCase(),
//                           style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.4),
//                         ),
//                       ],
//                     ),
//
//                     // ROW 3: Conditional Structural Attachment Layer (Only shows if files exist)
//                     if (hasAttachments) ...[
//                       const SizedBox(height: 12),
//                       Container(color: const Color(0xFFF1F5F9), height: 1),
//                       const SizedBox(height: 10),
//                       _buildMediaThirdLineRow(entry),
//                     ],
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
//   Widget _buildMediaThirdLineRow(dynamic entry) {
//     return Row(
//       children: [
//         const Icon(Icons.layers_outlined, size: 12, color: Color(0xFF94A3B8)),
//         const SizedBox(width: 6),
//         const Text(
//           'ATTACHMENTS:',
//           style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF94A3B8), letterSpacing: 0.5),
//         ),
//         const SizedBox(width: 8),
//         if (entry.hasPdf) ...[
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//             decoration: BoxDecoration(
//               color: const Color(0xFFFEE2E2),
//               borderRadius: BorderRadius.circular(4),
//               border: Border.all(color: const Color(0xFFFCA5A5), width: 0.5),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.picture_as_pdf_rounded, size: 10, color: Color(0xFFDC2626)),
//                 SizedBox(width: 4),
//                 Text('DOCUMENT.PDF', style: TextStyle(color: Color(0xFFDC2626), fontSize: 8, fontWeight: FontWeight.w700)),
//               ],
//             ),
//           ),
//           const SizedBox(width: 6),
//         ],
//         if (entry.hasImage)
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//             decoration: BoxDecoration(
//               color: const Color(0xFFE0F2FE),
//               borderRadius: BorderRadius.circular(4),
//               border: Border.all(color: const Color(0xFF7DD3FC), width: 0.5),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.image_rounded, size: 10, color: Color(0xFF0284C7)),
//                 SizedBox(width: 4),
//                 Text('RECEIPT_IMG', style: TextStyle(color: Color(0xFF0284C7), fontSize: 8, fontWeight: FontWeight.w700)),
//               ],
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _buildBottomEntryActionBar(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.only(
//           left: 12, right: 12,
//           top: 14,
//           bottom: MediaQuery.of(context).padding.bottom + 12
//       ),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Color(0xFFEFEFEF))),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: SizedBox(
//               height: 46,
//               child: ElevatedButton(
//                 onPressed: () {
//                   controller.selectedTransactionType.value = 'get';
//                   _showAddTransactionSheet(context);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFFE0533C),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                   elevation: 0,
//                 ),
//                 child: const Text('YOU GIVE (GET)', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: SizedBox(
//               height: 46,
//               child: ElevatedButton(
//                 onPressed: () {
//                   controller.selectedTransactionType.value = 'got';
//                   _showAddTransactionSheet(context);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF00A389),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                   elevation: 0,
//                 ),
//                 child: const Text('YOU TAKE (GOT)', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showAddTransactionSheet(BuildContext context) {
//     Get.bottomSheet(
//       Container(
//         padding: EdgeInsets.only(top: 24, left: 24, right: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'New Entry for ${customer.customerName}',
//                     style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1A1A1A)),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.close_rounded, size: 20, color: Color(0xFF7A7A7A)),
//                     onPressed: () => Get.back(),
//                   )
//                 ],
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 controller: controller.amountController,
//                 keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                 decoration: InputDecoration(
//                   labelText: 'Transaction Amount (₹)',
//                   prefixText: '₹ ',
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                   enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFD0D0D0))),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: controller.descriptionController,
//                 decoration: InputDecoration(
//                   labelText: 'Description / Notes',
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                   enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFD0D0D0))),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: controller.partnerController,
//                 decoration: InputDecoration(
//                   labelText: 'Partner Name (Optional)',
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                   enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFD0D0D0))),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 height: 48,
//                 child: ElevatedButton(
//                   onPressed: () => controller.addEntryToCustomer(customer),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF00A389),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                     elevation: 0,
//                   ),
//                   child: const Text('Save Record Entry', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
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



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'Customers.dart';

class PartyEntryListPage extends StatelessWidget {
  final CustomerLedger customer;
  final controller = Get.find<TransactionController>();

  PartyEntryListPage({Key? key, required this.customer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF0F172A), size: 16),
          onPressed: () => Get.back(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              customer.customerName,
              style: const TextStyle(color: Color(0xFF0F172A), fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            const Text(
              'Statement Entries Ledger',
              style: TextStyle(color: Color(0xFF64748B), fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: Column(
        children: [
          _buildPartySummaryHeaderCard(),
          Expanded(child: _buildEntriesListView()),
        ],
      ),
      bottomNavigationBar: _buildBottomEntryActionBar(context),
    );
  }

  Widget _buildPartySummaryHeaderCard() {
    return Obx(() {
      final balance = customer.finalAmount;
      final isGot = balance >= 0;
      final primaryColor = isGot ? const Color(0xFF10B981) : const Color(0xFFEF4444);
      final surfaceColor = isGot ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2);

      return Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F172A).withOpacity(0.03),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NET ACCOUNT POSITION',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B), letterSpacing: 0.8),
                ),
                const SizedBox(height: 6),
                Text(
                  '₹${balance.abs().toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: primaryColor, letterSpacing: -0.5),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: primaryColor.withOpacity(0.12), width: 1),
              ),
              child: Text(
                isGot ? 'YOU GOT' : 'YOU GIVE',
                style: TextStyle(color: primaryColor, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildEntriesListView() {
    return Obx(() {
      final entries = customer.entries;
      if (entries.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.receipt_long_rounded, size: 40, color: Color(0xFFCBD5E1)),
              SizedBox(height: 12),
              Text(
                'No active ledger transactions logged.',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        itemCount: entries.length,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemBuilder: (context, index) {
          final entry = entries[index];
          final isGot = entry.type == 'got';
          final primaryColor = isGot ? const Color(0xFF10B981) : const Color(0xFFEF4444);
          final backgroundTint = isGot ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2);

          final String createdByName = "System";
          final String firstLetter = createdByName.isNotEmpty ? createdByName[0].toUpperCase() : "S";
          final bool hasAttachments = entry.hasPdf || entry.hasImage;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withOpacity(0.015),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: InkWell(
              onLongPress: () => controller.deleteTransaction(customer, entry),
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TWO-COLUMN COMPACT MASTER STRUCTURE
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // COLUMN LEFT: Content Profile Stack
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: backgroundTint,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: primaryColor.withOpacity(0.15), width: 1),
                                ),
                                child: Icon(
                                  isGot ? Icons.south_west_rounded : Icons.north_east_rounded,
                                  size: 14,
                                  color: primaryColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.desc.isEmpty ? 'No transaction notes' : entry.desc,
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF0F172A), height: 1.2),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),

                                    // Structured User-Metadata Row
                                    Wrap(
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      spacing: 6,
                                      runSpacing: 4,
                                      children: [
                                        Text(
                                          DateFormat('dd MMM yyyy').format(entry.date),
                                          style: const TextStyle(color: Color(0xFF64748B), fontSize: 11, fontWeight: FontWeight.w500),
                                        ),
                                        Container(width: 3, height: 3, decoration: const BoxDecoration(color: Color(0xFF94A3B8), shape: BoxShape.circle)),
                                        Container(
                                          width: 16,
                                          height: 16,
                                          alignment: Alignment.center,
                                          decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
                                          child: Text(
                                            firstLetter,
                                            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF475569)),
                                          ),
                                        ),
                                        Text(
                                          createdByName,
                                          style: const TextStyle(color: Color(0xFF475569), fontSize: 11, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 16),

                        // COLUMN RIGHT: Financial Valuation Ledger Metrics
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${isGot ? "+" : "-"} ₹${entry.amount.toStringAsFixed(2)}',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: primaryColor, letterSpacing: -0.3),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                entry.paymentMode.toUpperCase(),
                                style: const TextStyle(color: Color(0xFF475569), fontSize: 8, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // SECTION 3: Premium Structural Document Layer
                    if (hasAttachments) ...[
                      const SizedBox(height: 14),
                      Container(color: const Color(0xFFF1F5F9), height: 1),
                      const SizedBox(height: 12),
                      _buildMediaThirdLineRow(entry),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildMediaThirdLineRow(dynamic entry) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const Icon(Icons.attach_file_rounded, size: 13, color: Color(0xFF94A3B8)),
        const Text(
          'ATTACHED:',
          style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF94A3B8), letterSpacing: 0.5),
        ),
        if (entry.hasPdf)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFFCA5A5), width: 0.5),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.picture_as_pdf_rounded, size: 11, color: Color(0xFFDC2626)),
                const SizedBox(width: 4),
                Text('DOCUMENT.PDF', style: TextStyle(color: Color(0xFFDC2626), fontSize: 8, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        if (entry.hasImage)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFF7DD3FC), width: 0.5),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.image_rounded, size: 11, color: Color(0xFF0284C7)),
                const SizedBox(width: 4),
                Text('RECEIPT_IMAGE', style: TextStyle(color: Color(0xFF0284C7), fontSize: 8, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildBottomEntryActionBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: 16, right: 16,
          top: 14,
          bottom: MediaQuery.of(context).padding.bottom + 12
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  controller.selectedTransactionType.value = 'get';
                  _showAddTransactionSheet(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('YOU GIVE (GET)', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  controller.selectedTransactionType.value = 'got';
                  _showAddTransactionSheet(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('YOU TAKE (GOT)', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddTransactionSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.only(top: 24, left: 24, right: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'New Entry for ${customer.customerName}',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF0F172A)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20, color: Color(0xFF64748B)),
                    onPressed: () => Get.back(),
                  )
                ],
              ),
              const SizedBox(height: 18),
              TextField(
                controller: controller.amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Transaction Amount (₹)',
                  prefixText: '₹ ',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller.descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description / Notes',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller.partnerController,
                decoration: InputDecoration(
                  labelText: 'Partner Name (Optional)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => controller.addEntryToCustomer(customer),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text('Save Record Entry', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}