import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/transaction_controller.dart';
import '../../data/models/customer_ledger_model.dart';
import '../../data/models/ledger_entry_model.dart';
import 'transaction_detail_page.dart';

class PartyEntryListPage extends StatelessWidget {
  final CustomerLedger customer;
  final controller = Get.find<TransactionController>();
  final RxString entryFilter = 'all'.obs;

  PartyEntryListPage({Key? key, required this.customer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Obx(() {
        final liveCustomer = controller.customerList.firstWhere(
          (c) => c.partyId == customer.partyId,
          orElse: () => customer,
        );
        return Column(
          children: [
            // Top Hero Banner with blue theme gradient, back button, and bubble effect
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
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () => Get.back(),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              height: 38,
                              width: 38,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white.withOpacity(0.15)),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  liveCustomer.customerName,
                                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Statement Entries Ledger',
                                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildPartySummaryHeaderCard(liveCustomer),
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
            
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 8),
              child: _buildBadgeFilterRow(),
            ),
            Expanded(child: _buildEntriesListView(liveCustomer)),
          ],
        );
      }),
      bottomNavigationBar: _buildBottomEntryActionBar(context),
    );
  }

  Widget _buildPartySummaryHeaderCard(CustomerLedger liveCustomer) {
    final balance = liveCustomer.netBalance;
    final isGot = balance >= 0;
    final primaryColor = isGot ? const Color(0xFF10B981) : const Color(0xFFEF4444);
    final surfaceColor = isGot ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.zero,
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
      child: Column(
        children: [
          // Net Position Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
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
          ),
          
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          
          // Totals split row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF10B981),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'TOTAL YOU GOT',
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF64748B), letterSpacing: 0.5),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '₹${liveCustomer.totalGot.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF10B981)),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 32,
                  color: const Color(0xFFE2E8F0),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEF4444),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'TOTAL YOU GIVE',
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF64748B), letterSpacing: 0.5),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '₹${liveCustomer.totalGet.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFFEF4444)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEntriesListView(CustomerLedger liveCustomer) {
    final allEntries = liveCustomer.entries;
    final entries = allEntries.where((entry) {
      if (entryFilter.value == 'all') return true;
      return entry.type == entryFilter.value;
    }).toList();

    if (entries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.receipt_long_rounded, size: 40, color: Color(0xFFCBD5E1)),
            const SizedBox(height: 12),
            Text(
              entryFilter.value == 'all'
                  ? 'No active ledger transactions logged.'
                  : 'No matching transactions logged.',
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 13, fontWeight: FontWeight.w500),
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
              onTap: () => Get.to(() => TransactionDetailPage(transactionItem: {
                'customerName': liveCustomer.customerName,
                'type': entry.type,
                'amount': entry.amount,
                'date': entry.date,
                'desc': entry.desc,
                'partnerName': entry.partnerName,
                'paymentMode': entry.paymentMode,
                'hasImage': entry.hasImage,
                'hasPdf': entry.hasPdf,
              })),
              onLongPress: () => controller.deleteTransaction(liveCustomer, entry),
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
    final liveCustomer = controller.customerList.firstWhere(
      (c) => c.partyId == customer.partyId,
      orElse: () => customer,
    );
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
                    'New Entry for ${liveCustomer.customerName}',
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
                  onPressed: () => controller.addEntryToCustomer(liveCustomer),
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

  Widget _buildBadgeFilterRow() {
    final activeFilter = entryFilter.value;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _filterBadge(
          label: 'All Entries',
          isActive: activeFilter == 'all',
          activeBg: const Color(0xFFEFF6FF),
          activeBorder: const Color(0xFFBFDBFE),
          activeText: const Color(0xFF1E40AF),
          dotColor: const Color(0xFF2563EB),
          onTap: () => entryFilter.value = 'all',
        ),
        const SizedBox(width: 10),
        _filterBadge(
          label: 'You Got',
          isActive: activeFilter == 'got',
          activeBg: const Color(0xFFECFDF5),
          activeBorder: const Color(0xFFA7F3D0),
          activeText: const Color(0xFF065F46),
          dotColor: const Color(0xFF059669),
          onTap: () => entryFilter.value = 'got',
        ),
        const SizedBox(width: 10),
        _filterBadge(
          label: 'You Give',
          isActive: activeFilter == 'get',
          activeBg: const Color(0xFFFEF2F2),
          activeBorder: const Color(0xFFFECACA),
          activeText: const Color(0xFF991B1B),
          dotColor: const Color(0xFFDC2626),
          onTap: () => entryFilter.value = 'get',
        ),
      ],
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
}
