import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/transaction_controller.dart';

class TransactionDetailPage extends StatelessWidget {
  final Map<String, dynamic> transactionItem;

  const TransactionDetailPage({Key? key, required this.transactionItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isGot = transactionItem['type'] == 'got';
    final semanticColor = isGot ? const Color(0xFF00875A) : const Color(0xFFDE350B);
    final surfaceTint = isGot ? const Color(0xFFE3FCEF) : const Color(0xFFFFEBE6);

    // Simulated states for dynamic file uploads
    final bool hasImageProof = transactionItem['hasImage'] ?? true;
    final bool hasPdfReceipt = transactionItem['hasPdf'] ?? false;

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
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFDE350B), size: 20),
            onPressed: () => _showDeleteConfirmation(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Customer Context Header ---
            _buildCustomerHeader(),
            const SizedBox(height: 16),

            // --- 2. Financial Amount Card (With Creator/Partner Tracking Inside) ---
            _buildSectionTitle('TRANSACTION PARAMETERS'),
            _buildFinancialAmountCard(semanticColor, surfaceTint, isGot),
            const SizedBox(height: 24),

            // --- 3. Single-Row Document Upload Layout ---
            _buildSectionTitle('DOCUMENTATION & RECEIPTS'),
            _buildUnifiedUploadRow(hasImageProof, hasPdfReceipt),
            const SizedBox(height: 20),

            // --- 4. Dynamic Live File Viewer Stack ---
            _buildRenderedAssetsList(hasImageProof, hasPdfReceipt),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // --- UI BUILDING BLOCKS ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 8),
      child: Text(
        title,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[500], letterSpacing: 0.8),
      ),
    );
  }

  // Top Customer Identification
  Widget _buildCustomerHeader() {
    final controller = Get.find<TransactionController>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A), // Strong dark contrast for customers
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transactionItem['customerName'] ?? 'Kishan Akbari', // Main Customer Focus
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A), letterSpacing: -0.2),
                ),
                const SizedBox(height: 2),
                Text(
                  '${controller.currentPartyType.value} Ledger Account',
                  style: TextStyle(fontSize: 11, color: Colors.grey[500], fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Core Financial Card with User/Partner log embedded inside
  Widget _buildFinancialAmountCard(Color semanticColor, Color surfaceTint, bool isGot) {
    final formattedDate = DateFormat('dd MMMM yyyy • hh:mm a').format(transactionItem['date']);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEFEFEF)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.012), blurRadius: 10, offset: const Offset(0, 4)),
        ],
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
                    child: Text(
                      isGot ? 'YOU GOT' : 'YOU GET',
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: semanticColor, letterSpacing: 0.5),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${isGot ? "+" : "-"} ₹${transactionItem['amount'].toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: semanticColor, letterSpacing: -0.8),
                  ),
                ],
              ),

              // Floating Edit Button
              InkWell(
                onTap: () => Get.snackbar('Modify Request', 'Opening entry editor configuration...', snackPosition: SnackPosition.BOTTOM),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFEAEAEA)),
                  ),
                  child: const Icon(Icons.mode_edit_outline_rounded, color: Color(0xFF42526E), size: 16),
                ),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: Color(0xFFF5F5F5), height: 1),
          ),

          // Payment Mode and execution date stamps
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(6)),
                child: Text(
                  transactionItem['paymentMode']?.toString().toUpperCase() ?? 'CASH',
                  style: const TextStyle(color: Color(0xFF4A4A4A), fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  formattedDate,
                  textAlign: TextAlign.end,
                  style: const TextStyle(fontSize: 11, color: Color(0xFF8A94A6), fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),

          if (transactionItem['desc']?.toString().isNotEmpty ?? false) ...[
            const SizedBox(height: 12),
            Text(
              transactionItem['desc'],
              style: const TextStyle(fontSize: 13, color: Color(0xFF6B778C), height: 1.4),
            )
          ],

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xFFF5F5F5), height: 1),
          ),

          // --- Embedded Partner Tracking Container ---
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.supervised_user_circle_outlined, size: 16, color: Color(0xFF0052CC)),
                const SizedBox(width: 8),
                Text(
                  'Added by partner:',
                  style: TextStyle(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 4),
                Text(
                  transactionItem['partnerName'] ?? 'Rajesh Kumar', // Target user name visibility hook
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
                ),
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
        Expanded(
          child: _buildActionUploadButton(
            label: hasImage ? 'Change Image' : 'Snap Photo',
            icon: Icons.camera_enhance_outlined,
            themeColor: const Color(0xFF0052CC),
            onTap: () => Get.snackbar('Camera System', 'Launching device camera capture module...'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionUploadButton(
            label: hasPdf ? 'Replace PDF' : 'Upload PDF',
            icon: Icons.cloud_upload_outlined,
            themeColor: const Color(0xFFFF5630),
            onTap: () => Get.snackbar('File Manager', 'Querying systems document catalog indexes...'),
          ),
        ),
      ],
    );
  }

  Widget _buildActionUploadButton({required String label, required IconData icon, required Color themeColor, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEAEAEA)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: themeColor, size: 16),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF42526E)),
            ),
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
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEFEFEF)),
          ),
          child: Column(
            children: [
              if (hasImage)
                _buildFileRecordRow('Img_Statement_Receipt.jpg', 'Image Verification Proof Asset', Icons.image_outlined, const Color(0xFF0052CC), isLast: !hasPdf),
              if (hasPdf)
                _buildFileRecordRow('Invoice_Payload_Manifest.pdf', 'Secure PDF Account Ledger Audit', Icons.picture_as_pdf_outlined, const Color(0xFFFF5630), isLast: true),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildFileRecordRow(String name, String sub, IconData icon, Color badgeColor, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF5F5F5))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: badgeColor.withOpacity(0.06), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: badgeColor, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(fontSize: 10, color: Colors.grey[400], fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline_rounded, color: Color(0xFFBA261A), size: 16),
            onPressed: () => Get.snackbar('Purged', 'Asset detached from live context mapping.', snackPosition: SnackPosition.BOTTOM),
          )
        ],
      ),
    );
  }

  void _showDeleteConfirmation() {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Purge Record?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
        content: const Text('This process instantly drops the specified data array from database memory trees permanently.', style: TextStyle(fontSize: 13, color: Color(0xFF555555))),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('CANCEL', style: TextStyle(color: Color(0xFF666666), fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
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
