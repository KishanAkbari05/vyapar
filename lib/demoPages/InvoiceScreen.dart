import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapar/demoPages/dashboard.dart';

class InvoiceItemModel {
  final String particular;
  final int jodi;
  final int box;
  final double rate;

  InvoiceItemModel({
    required this.particular,
    required this.jodi,
    required this.box,
    required this.rate,
  });

  int get jodiTotal => jodi * box;
  double get totalAmount => jodiTotal * rate;
}

class InvoiceController extends GetxController {
  final RxString currentBusinessTitle = "".obs;
  final RxString selectedLanguage = "Gujarati".obs;

  final TextEditingController clientNameController = TextEditingController();
  final TextEditingController invoiceNoController = TextEditingController();
  final RxString invoiceDate = "02/06/2026".obs;

  final TextEditingController particularController = TextEditingController();
  final TextEditingController jodiController = TextEditingController();
  final TextEditingController boxController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  final RxList<InvoiceItemModel> invoiceItems = <InvoiceItemModel>[].obs;

  double get grandTotal => invoiceItems.fold(0.0, (sum, item) => sum + item.totalAmount);

  String formatNumber(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    String fixed = value.toStringAsFixed(2);
    if (fixed.endsWith('0')) {
      fixed = fixed.substring(0, fixed.length - 1);
    }
    return fixed;
  }

  bool validateInvoiceSubmission() {
    if (invoiceNoController.text.trim().isEmpty) {
      Get.snackbar(
        "Invoice Number Required",
        "Please enter an invoice number before processing the print request.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xff065F46),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.warning_amber_rounded, color: Colors.amberAccent),
      );
      return false;
    }
    return true;
  }

  void toggleLanguage() {
    selectedLanguage.value = selectedLanguage.value == "Gujarati" ? "English" : "Gujarati";
  }

  void addItemRow() {
    final particular = particularController.text.trim();
    final jodi = int.tryParse(jodiController.text.trim()) ?? 0;
    final box = int.tryParse(boxController.text.trim()) ?? 0;
    final rate = double.tryParse(rateController.text.trim()) ?? 0.0;

    if (particular.isEmpty || jodi <= 0 || box <= 0 || rate <= 0.0) {
      Get.snackbar(
        "Invalid Details",
        "Please check all product metrics fields before adding.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    invoiceItems.add(InvoiceItemModel(particular: particular, jodi: jodi, box: box, rate: rate));

    particularController.clear();
    jodiController.clear();
    boxController.clear();
    rateController.clear();

    Get.back();
  }
}

class InvoiceScreen extends StatelessWidget {
  final String customerName;
  final String businessTitle;

  final InvoiceController controller = Get.put(InvoiceController());
  final CustomerController customerController = Get.find<CustomerController>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  InvoiceScreen({super.key, required this.customerName, required this.businessTitle}) {
    controller.clientNameController.text = customerName;
    controller.currentBusinessTitle.value = businessTitle;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xffF0F4F8), // Subtle slate-tinted crisp white space
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: const Text("Generate Invoice", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
        backgroundColor: Colors.indigo.shade700,
        // foregroundColor: const Color(0xff0F172A),
        elevation: 0,
        centerTitle: true,
        // border: const Border(bottom: BorderSide(color: Color(0xffE2E8F0), width: 1)),
      ),
      endDrawer: _buildSidebarForm(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              /// MAIN BILL CONTAINER WITH PREMIUM ELEVATION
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
                      /// HEADER STATIONARY AREA
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(top: 13, bottom: 13),
                        decoration:  BoxDecoration(
                          color: Color(0xffF8FAFC),
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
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
                              Text(
                                controller.currentBusinessTitle.value,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Color(0xff065F46), fontWeight: FontWeight.w800, fontSize: 20, letterSpacing: 1),
                              ),
                            ],
                          );
                        }),
                      ),

                      /// METADATA CONTROLS CARD LAYER (60/40 Split Layout)
                      IntrinsicHeight(
                        child: Row(
                          children: [
                            /// PARTY NAME INPUT INFO BLOCK
                            // Expanded(
                            //   flex: 6,
                            //   child: Padding(
                            //     padding: const EdgeInsets.all(12.0),
                            //     child: Column(
                            //       crossAxisAlignment: CrossAxisAlignment.start,
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         const Text("PARTY (M/S)", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B), letterSpacing: 0.5)),
                            //         const SizedBox(height: 6),
                            //         Expanded(
                            //           child: TextField(
                            //             controller: controller.clientNameController,
                            //             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff1E293B)),
                            //             maxLines: 2,
                            //             minLines: 1,
                            //             decoration: const InputDecoration(
                            //                 border: InputBorder.none,
                            //                 isDense: true,
                            //                 contentPadding: EdgeInsets.zero
                            //             ),
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),

                            /// PARTY NAME SEARCHABLE DROPDOWN / INPUT BLOCK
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
                                      child: Autocomplete<CustomerModel>(
                                        displayStringForOption: (CustomerModel option) => option.name,
                                        initialValue: TextEditingValue(text: controller.clientNameController.text),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          // Dynamically updates controller text as the user types a custom name
                                          controller.clientNameController.text = textEditingValue.text;

                                          if (textEditingValue.text.isEmpty) {
                                            return customerController.filteredCustomers;
                                          }
                                          return customerController.filteredCustomers.where((CustomerModel option) {
                                            return option.name.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (CustomerModel selection) {
                                          controller.clientNameController.text = selection.name;
                                          FocusManager.instance.primaryFocus?.unfocus();
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          // Syncs the internal Autocomplete controller with your GetX controller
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
                                                width: MediaQuery.of(context).size.width * 0.52, // Matches the 60% layout split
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
                                                    final CustomerModel option = options.elementAt(index);
                                                    return InkWell(
                                                      onTap: () => onSelected(option),
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                                        // border: index != options.length - 1
                                                        //     ? const Border(bottom: BorderSide(color: Color(0xffF1F5F9)))
                                                        //     : null,
                                                        child: Text(
                                                          option.name,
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

                            /// INVOICE NUMBER & SYSTEM DATE TRACK
                            Expanded(
                              flex: 4,
                              child: Container(
                                color: const Color(0xffF8FAFC),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      child: Row(
                                        children: [
                                          Text("INV NO: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
                                          SizedBox(width: 4),
                                          Expanded(
                                            child: TextField(
                                              keyboardType: TextInputType.number,
                                              controller: controller.invoiceNoController,
                                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.redAccent),
                                              decoration: InputDecoration(
                                                  hintText: "Enter No.",
                                                  hintStyle: TextStyle(color: Color(0xff94A3B8), fontSize: 12, fontWeight: FontWeight.w500),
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
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: Alignment.centerLeft,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Text("DATE: ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: Color(0xff64748B))),
                                            const SizedBox(width: 4),
                                            Obx(() => Text(
                                                controller.invoiceDate.value,
                                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xff1E293B))
                                            )),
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

                      /// DEEP EMERALD GREEN TABLE HEADER BANNER
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.teal,
                          // color: Color(0xff065F46),
                          border: Border.symmetric(horizontal: BorderSide(
                              // color: Color(0xff047857),
                              color: Colors.teal.shade400,
                              width: 1
                          )),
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

                      /// DYNAMIC SCROLLABLE DATA ROWS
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

                      /// GRAND TOTAL SUMMARY FOOTER WITH RICH PURPLE ACCENT
                      Container(
                        decoration: const BoxDecoration(
                          color: Color(0xffF8FAFC),
                          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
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

              /// BOTTOM APP CONTROL SYSTEMS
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
                        onPressed: () {
                          if (controller.validateInvoiceSubmission()) {
                            // Printing operations routing logic maps here
                          }
                        },
                        icon: const Icon(Icons.print_outlined, size: 16),
                        label: const Text("PRINT BILL", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, letterSpacing: 0.2)),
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
    );
  }

  /// PREMIUM INPUT SIDE DRAWER FORM SHEET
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
        child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11, color: Colors.white)),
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