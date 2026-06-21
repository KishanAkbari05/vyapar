import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'Customers.dart';

class CustomerDetailPage extends StatelessWidget {
  final CustomerLedger customer;
  final controller = Get.find<TransactionController>();

  CustomerDetailPage({Key? key, required this.customer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1A1A1A), size: 16),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Transaction Audit',
          style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: -0.3),
        ),
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: Obx(() {
        final entries = customer.entries;
        if (entries.isEmpty) {
          return const Center(child: Text('No active transaction entries recorded for this client.', style: TextStyle(color: Colors.grey, fontSize: 13)));
        }

        return ListView.builder(
          itemCount: entries.length,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemBuilder: (context, index) {
            final entryItem = entries[index];
            final isGot = entryItem.type == 'got';
            final semanticColor = isGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
            final surfaceTint = isGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6);

            final bool hasImageProof = entryItem.hasImage;
            final bool hasPdfReceipt = entryItem.hasPdf;

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. Customer Context Header ---
                  _buildCustomerHeader(),
                  const SizedBox(height: 16),

                  // --- 2. Financial Amount Card ---
                  _buildSectionTitle('TRANSACTION PARAMETERS'),
                  _buildFinancialAmountCard(entryItem, semanticColor, surfaceTint, isGot),
                  const SizedBox(height: 24),

                  // --- 3. Single-Row Document Upload Layout ---
                  _buildSectionTitle('DOCUMENTATION & RECEIPTS'),
                  _buildUnifiedUploadRow(hasImageProof, hasPdfReceipt),
                  const SizedBox(height: 20),

                  // --- 4. Dynamic Live File Viewer Stack ---
                  _buildRenderedAssetsList(hasImageProof, hasPdfReceipt),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Divider(color: Color(0xFFEFEFEF), height: 1),
                  ),
                ],
              ),
            );
          },
        );
      }),

      // Bottom Entry Creator Action Bar Hook
      bottomNavigationBar: _buildBottomActionsDock(context),
    );
  }

  // --- UI COMPONENT BLOCKS (KEEPS YOUR GRAPHIC DESIGN UNCHANGED) ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 8),
      child: Text(
        title,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[500], letterSpacing: 0.8),
      ),
    );
  }

  Widget _buildCustomerHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      child: Row(
        children: [
          Container(
            height: 44, width: 44,
            decoration: const BoxDecoration(color: Color(0xFF1A1A1A), shape: BoxShape.circle),
            child: const Icon(Icons.person_outline_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customer.customerName,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A), letterSpacing: -0.2),
                ),
                const SizedBox(height: 2),
                Text('Customer Ledger Account', style: TextStyle(fontSize: 11, color: Colors.grey[500], fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialAmountCard(LedgerEntry entryItem, Color semanticColor, Color surfaceTint, bool isGot) {
    final formattedDate = DateFormat('dd MMMM yyyy • hh:mm a').format(entryItem.date);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEFEFEF)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.012), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: surfaceTint, borderRadius: BorderRadius.circular(20)),
                    child: Text(isGot ? 'YOU GOT' : 'YOU GET', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: semanticColor, letterSpacing: 0.5)),
                  ),
                  const SizedBox(height: 8),
                  Text('${isGot ? "+" : "-"} \$${entryItem.amount.toStringAsFixed(2)}', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: semanticColor, letterSpacing: -0.8)),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFDE350B), size: 20),
                    onPressed: () => _showDeleteConfirmation(entryItem),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    onTap: () => Get.snackbar('Modify Request', 'Opening entry editor configuration...', snackPosition: SnackPosition.BOTTOM),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFEAEAEA))),
                      child: const Icon(Icons.mode_edit_outline_rounded, color: Color(0xFF42526E), size: 16),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Divider(color: Color(0xFFF5F5F5), height: 1)),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(6)),
                child: Text(entryItem.paymentMode.toUpperCase(), style: const TextStyle(color: Color(0xFF4A4A4A), fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(formattedDate, textAlign: TextAlign.end, style: const TextStyle(fontSize: 11, color: Color(0xFF8A94A6), fontWeight: FontWeight.w600))),
            ],
          ),
          if (entryItem.desc.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(entryItem.desc, style: const TextStyle(fontSize: 13, color: Color(0xFF6B778C), height: 1.4))
          ],
          const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(color: Color(0xFFF5F5F5), height: 1)),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF8F9FA), borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                const Icon(Icons.supervised_user_circle_outlined, size: 16, color: Color(0xFF0052CC)),
                const SizedBox(width: 8),
                Text('Added by partner:', style: TextStyle(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500)),
                const SizedBox(width: 4),
                Text(entryItem.partnerName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildUnifiedUploadRow(bool hasImage, bool hasPdf) {
    return Row(
      children: [
        Expanded(child: _buildActionUploadButton(label: hasImage ? 'Change Image' : 'Snap Photo', icon: Icons.camera_enhance_outlined, themeColor: const Color(0xFF0052CC), onTap: () => Get.snackbar('Camera System', 'Launching device camera capture module...'))),
        const SizedBox(width: 10),
        Expanded(child: _buildActionUploadButton(label: hasPdf ? 'Replace PDF' : 'Upload PDF', icon: Icons.cloud_upload_outlined, themeColor: const Color(0xFFFF5630), onTap: () => Get.snackbar('File Manager', 'Querying systems document catalog indexes...'))),
      ],
    );
  }

  Widget _buildActionUploadButton({required String label, required IconData icon, required Color themeColor, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFEAEAEA))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: themeColor, size: 16),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF42526E))),
          ],
        ),
      ),
    );
  }

  Widget _buildRenderedAssetsList(bool hasImage, bool hasPdf) {
    if (!hasImage && !hasPdf) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('ACTIVE ATTACHED LIVE FILES'),
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFEFEFEF))),
          child: Column(
            children: [
              if (hasImage) _buildFileRecordRow('Img_Statement_Receipt.jpg', 'Image Verification Proof Asset', Icons.image_outlined, const Color(0xFF0052CC), isLast: !hasPdf),
              if (hasPdf) _buildFileRecordRow('Invoice_Payload_Manifest.pdf', 'Secure PDF Account Ledger Audit', Icons.picture_as_pdf_outlined, const Color(0xFFFF5630), isLast: true),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildFileRecordRow(String name, String sub, IconData icon, Color badgeColor, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF5F5F5)))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: badgeColor.withOpacity(0.06), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: badgeColor, size: 16)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))), const SizedBox(height: 2), Text(sub, style: TextStyle(fontSize: 10, color: Colors.grey[400], fontWeight: FontWeight.w500))])),
          IconButton(icon: const Icon(Icons.remove_circle_outline_rounded, color: Color(0xFFBA261A), size: 16), onPressed: () => Get.snackbar('Purged', 'Asset detached from live context mapping.', snackPosition: SnackPosition.BOTTOM))
        ],
      ),
    );
  }

  Widget _buildBottomActionsDock(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFEEEEEE)))),
      child: Row(
        children: [
          Expanded(child: ElevatedButton(onPressed: () { controller.selectedTransactionType.value = 'get'; _showEntryBottomSheet(context); }, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDE350B), padding: const EdgeInsets.symmetric(vertical: 12)), child: const Text('GIVE PAYMENT (YOU GET)', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)))),
          const SizedBox(width: 10),
          Expanded(child: ElevatedButton(onPressed: () { controller.selectedTransactionType.value = 'got'; _showEntryBottomSheet(context); }, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00875A), padding: const EdgeInsets.symmetric(vertical: 12)), child: const Text('TAKE PAYMENT (YOU GOT)', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)))),
        ],
      ),
    );
  }

  void _showEntryBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.only(top: 16, left: 24, right: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Record Ledger to ${customer.customerName}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 10),
              TextField(controller: controller.amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount')),
              TextField(controller: controller.descriptionController, decoration: const InputDecoration(labelText: 'Notes')),
              TextField(controller: controller.partnerController, decoration: const InputDecoration(labelText: 'Added By Partner')),
              const SizedBox(height: 15),
              ElevatedButton(onPressed: () => controller.addEntryToCustomer(customer), child: const Text('Save Record Ledger'))
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showDeleteConfirmation(LedgerEntry item) {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Purge Record?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
        content: const Text('This process instantly drops the specified data array from database memory trees permanently.', style: TextStyle(fontSize: 13, color: Color(0xFF555555))),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('CANCEL', style: TextStyle(color: Color(0xFF666666), fontWeight: FontWeight.w600))),
          ElevatedButton(
            onPressed: () {
              controller.deleteTransaction(customer, item);
              Get.back();
              Get.snackbar('Purged', 'Ledger context indexes updated successfully.', backgroundColor: const Color(0xFFDE350B), colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDE350B), elevation: 0),
            child: const Text('CONFIRM PURGE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}