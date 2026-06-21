// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';
//
// import '../../domain/usecases/invoice_usecases.dart';
// import '../../data/models/invoice_item_model.dart';
// import '../../domain/entities/bill_item_entity.dart';
// import '../../data/repositories/invoice_repository_impl.dart';
//
// class InvoiceController extends GetxController {
//   late final CreateBillUseCase _createBillUseCase;
//   late final GetBillsUseCase _getBillsUseCase;
//
//   // Business Defaults matching your layout sample
//   final RxString currentBusinessTitle = "Shree Ram Trading Co.".obs;
//   final RxString selectedLanguage = "English".obs;
//
//   final TextEditingController clientNameController = TextEditingController();
//   final TextEditingController clientMobileController = TextEditingController();
//   final TextEditingController clientAddressController = TextEditingController();
//   final TextEditingController invoiceNoController = TextEditingController();
//   final RxString invoiceDate = "".obs;
//
//   final TextEditingController particularController = TextEditingController();
//   final TextEditingController jodiController = TextEditingController();
//   final TextEditingController boxController = TextEditingController();
//   final TextEditingController rateController = TextEditingController();
//
//   final RxList<InvoiceItemModel> invoiceItems = <InvoiceItemModel>[].obs;
//
//   double get grandTotal => invoiceItems.fold(0.0, (sum, item) => sum + item.totalAmount);
//   int get grandTotalJodi => invoiceItems.fold(0, (sum, item) => sum + item.jodiTotal.toInt());
//
//   InvoiceController() {
//     final invoiceRepo = InvoiceRepositoryImpl();
//     _createBillUseCase = CreateBillUseCase(invoiceRepo);
//     _getBillsUseCase = GetBillsUseCase(invoiceRepo);
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     invoiceDate.value = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   }
//
//   String formatNumber(double value) {
//     if (value == value.toInt()) {
//       return NumberFormat('#,##,###').format(value.toInt());
//     }
//     return NumberFormat('#,##,###.00').format(value);
//   }
//
//   bool validateInvoiceSubmission() {
//     if (clientNameController.text.trim().isEmpty) {
//       showErrorSnackbar("Client Name Required", "Please enter or select a client/party name.");
//       return false;
//     }
//     if (invoiceNoController.text.trim().isEmpty) {
//       showErrorSnackbar("Invoice Number Required", "Please enter an invoice number before processing.");
//       return false;
//     }
//     if (invoiceItems.isEmpty) {
//       showErrorSnackbar("No Items Added", "Please add at least one item to the bill.");
//       return false;
//     }
//     return true;
//   }
//
//   void showErrorSnackbar(String title, String message) {
//     Get.snackbar(
//       title,
//       message,
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.redAccent,
//       colorText: Colors.white,
//       margin: const EdgeInsets.all(16),
//       borderRadius: 12,
//       icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
//     );
//   }
//
//   void toggleLanguage() {
//     selectedLanguage.value = selectedLanguage.value == "Gujarati" ? "English" : "Gujarati";
//   }
//
//   void addItemRow() {
//     final particular = particularController.text.trim();
//     final jodi = int.tryParse(jodiController.text.trim()) ?? 0;
//     final box = int.tryParse(boxController.text.trim()) ?? 0;
//     final rate = double.tryParse(rateController.text.trim()) ?? 0.0;
//
//     if (particular.isEmpty || jodi <= 0 || box <= 0 || rate <= 0.0) {
//       showErrorSnackbar("Invalid Details", "Please check all product metrics fields before adding.");
//       return;
//     }
//
//     invoiceItems.add(InvoiceItemModel(
//       particular: particular,
//       jodi: jodi,
//       box: box,
//       rate: rate,
//     ));
//
//     particularController.clear();
//     jodiController.clear();
//     boxController.clear();
//     rateController.clear();
//
//     Get.back();
//   }
//
//   /// Generates the exact professional document mirroring your uploaded design asset
//   Future<pw.Document> generatePdfHelper() async {
//     final pdf = pw.Document();
//     final bool isGujarati = selectedLanguage.value == "Gujarati";
//
//     pw.Font font = pw.Font.helvetica();
//     pw.Font fontBold = pw.Font.helveticaBold();
//
//     if (isGujarati) {
//       try {
//         font = await PdfGoogleFonts.notoSansGujaratiRegular();
//         fontBold = await PdfGoogleFonts.notoSansGujaratiBold();
//       } catch (e) {
//         font = pw.Font.helvetica();
//         fontBold = pw.Font.helveticaBold();
//       }
//     }
//
//     pdf.addPage(
//       pw.Page(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(30),
//         build: (pw.Context context) {
//           return pw.Container(
//             decoration: pw.BoxDecoration(
//               border: pw.Border.all(color: PdfColors.black, width: 1.5),
//             ),
//             child: pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.stretch,
//               children: [
//                 // Header Business Info Block
//                 pw.Container(
//                   padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//                   alignment: pw.Alignment.center,
//                   decoration: const pw.BoxDecoration(
//                     border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
//                   ),
//                   child: pw.Column(
//                     children: [
//                       pw.Text(
//                         currentBusinessTitle.value,
//                         style: pw.TextStyle(font: fontBold, fontSize: 26, color: PdfColors.black),
//                         textAlign: pw.TextAlign.center,
//                       ),
//                       pw.SizedBox(height: 2),
//                       pw.Text(
//                         "Rajkot Mo: ${clientMobileController.text.isNotEmpty ? clientMobileController.text : '9876543210'}",
//                         style: pw.TextStyle(font: font, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Party Metadata Box Split
//                 pw.Container(
//                   decoration: const pw.BoxDecoration(
//                     border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
//                   ),
//                   child: pw.Row(
//                     children: [
//                       // Left Side: Client Data
//                       pw.Expanded(
//                         flex: 65,
//                         child: pw.Container(
//                           padding: const pw.EdgeInsets.all(8),
//                           decoration: const pw.BoxDecoration(
//                             border: pw.Border(right: pw.BorderSide(color: PdfColors.black, width: 1.5)),
//                           ),
//                           child: pw.Column(
//                             crossAxisAlignment: pw.CrossAxisAlignment.start,
//                             children: [
//                               pw.Text("Party Name : ${clientNameController.text.toUpperCase()}", style: pw.TextStyle(font: fontBold, fontSize: 11)),
//                               pw.SizedBox(height: 6),
//                               pw.Text("Mo : 9313948865", style: pw.TextStyle(font: font, fontSize: 11)),
//                               pw.SizedBox(height: 6),
//                               pw.Text("Address : ${clientAddressController.text.isNotEmpty ? clientAddressController.text : 'Rajkot, Gujarat'}", style: pw.TextStyle(font: font, fontSize: 11)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       // Right Side: Invoice Meta
//                       pw.Expanded(
//                         flex: 35,
//                         child: pw.Container(
//                           padding: const pw.EdgeInsets.all(8),
//                           child: pw.Column(
//                             crossAxisAlignment: pw.CrossAxisAlignment.start,
//                             children: [
//                               pw.Text("Invoice No. : ${invoiceNoController.text}", style: pw.TextStyle(font: fontBold, fontSize: 11)),
//                               pw.SizedBox(height: 14),
//                               pw.Text("Date : ${invoiceDate.value}", style: pw.TextStyle(font: fontBold, fontSize: 11)),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // High-End Explicit Table Layout matching sample pixel lines
//                 pw.Expanded(
//                   child: pw.Table(
//                     border: const pw.TableBorder(
//                       verticalInside: pw.BorderSide(color: PdfColors.black, width: 1.0),
//                       bottom: pw.BorderSide(color: PdfColors.black, width: 1.5),
//                     ),
//                     columnWidths: const {
//                       0: pw.FlexColumnWidth(8),   // Sr No
//                       1: pw.FlexColumnWidth(32),  // Particular
//                       2: pw.FlexColumnWidth(12),  // Jodi
//                       3: pw.FlexColumnWidth(12),  // Box
//                       4: pw.FlexColumnWidth(16),  // Total Jodi
//                       5: pw.FlexColumnWidth(14),  // Rate
//                       6: pw.FlexColumnWidth(18),  // Amount
//                     },
//                     children: [
//                       // Table Headers Row
//                       pw.TableRow(
//                         decoration: const pw.BoxDecoration(
//                           border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
//                         ),
//                         children: [
//                           _buildHeaderCell("Sr No", fontBold),
//                           _buildHeaderCell("Particular", fontBold, align: pw.TextAlign.left),
//                           _buildHeaderCell("Jodi", fontBold),
//                           _buildHeaderCell("Box", fontBold),
//                           _buildHeaderCell("Total Jodi", fontBold),
//                           _buildHeaderCell("Rate", fontBold),
//                           _buildHeaderCell("Amount", fontBold, align: pw.TextAlign.right),
//                         ],
//                       ),
//
//                       // Render Items rows dynamically
//                       ...List.generate(invoiceItems.length, (index) {
//                         final item = invoiceItems[index];
//                         return pw.TableRow(
//                           children: [
//                             _buildDataCell("${index + 1}", font),
//                             _buildDataCell(item.particular, font, align: pw.TextAlign.left),
//                             _buildDataCell("${item.jodi}", font),
//                             _buildDataCell("${item.box}", font),
//                             _buildDataCell("${item.jodiTotal.toInt()}", font),
//                             _buildDataCell(formatNumber(item.rate), font),
//                             _buildDataCell(formatNumber(item.totalAmount), font, align: pw.TextAlign.right),
//                           ],
//                         );
//                       }),
//
//                       // Spacer empty block row filler to accurately replicate layout height style
//                       ...List.generate(12 - invoiceItems.length > 0 ? 12 - invoiceItems.length : 0, (index) {
//                         return pw.TableRow(
//                           children: List.generate(7, (_) => pw.Container(padding: const pw.EdgeInsets.symmetric(vertical: 10))),
//                         );
//                       }),
//                     ],
//                   ),
//                 ),
//
//                 // Total Jodi Bottom Section Bar
//                 pw.Container(
//                   padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: const pw.BoxDecoration(
//                     border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
//                   ),
//                   child: pw.Row(
//                     children: [
//                       pw.Text(
//                         "Total Jodi : $grandTotalJodi",
//                         style: pw.TextStyle(font: fontBold, fontSize: 13),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Grand Total Bottom Section Bar
//                 pw.Container(
//                   padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                   child: pw.Row(
//                     children: [
//                       pw.Text(
//                         "Grand Total : ${formatNumber(grandTotal)}",
//                         style: pw.TextStyle(font: fontBold, fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//
//     return pdf;
//   }
//
//   pw.Widget _buildHeaderCell(String text, pw.Font font, {pw.TextAlign align = pw.TextAlign.center}) {
//     return pw.Container(
//       padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
//       child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 11), textAlign: align),
//     );
//   }
//
//   pw.Widget _buildDataCell(String text, pw.Font font, {pw.TextAlign align = pw.TextAlign.center}) {
//     return pw.Container(
//       padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
//       child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 11), textAlign: align),
//     );
//   }
//
//   /// Submits document data tracking silently during export cycles
//   Future<void> submitAndPrintBill(String partyId, {bool isSilent = false}) async {
//     try {
//       final List<BillItemEntity> billItems = invoiceItems.map((item) => BillItemEntity(
//         billItemId: '',
//         billId: '',
//         itemName: item.particular,
//         quantity: item.jodiTotal.toDouble(),
//         rate: item.rate,
//         amount: item.totalAmount,
//         createdAt: DateTime.now(),
//       )).toList();
//
//       final double totalAmount = grandTotal;
//
//       await _createBillUseCase(CreateBillParams(
//         businessId: 'BIZ001',
//         partyId: partyId,
//         billNumber: invoiceNoController.text.trim(),
//         billType: 'Standard',
//         subtotal: totalAmount,
//         discountAmount: 0.0,
//         taxAmount: 0.0,
//         totalAmount: totalAmount,
//         notes: 'Generated via Invoice Screen',
//         createdBy: 'USR001',
//         items: billItems,
//       ));
//
//       if (!isSilent) {
//         Get.snackbar(
//           "Bill Saved",
//           "Invoice #${invoiceNoController.text} was generated successfully.",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: const Color(0xff0F766E),
//           colorText: Colors.white,
//           margin: const EdgeInsets.all(16),
//         );
//         clearFormState();
//       }
//     } catch (e) {
//       if (!isSilent) {
//         Get.snackbar("Error", "Failed to save bill: $e", snackPosition: SnackPosition.BOTTOM);
//       }
//     }
//   }
//
//   void clearFormState() {
//     invoiceItems.clear();
//     invoiceNoController.clear();
//     clientNameController.clear();
//     clientMobileController.clear();
//     clientAddressController.clear();
//   }
//
//   Future<void> savePdfLocally(String partyId) async {
//     if (!validateInvoiceSubmission()) return;
//
//     try {
//       final pdf = await generatePdfHelper();
//
//       await Printing.layoutPdf(
//         onLayout: (PdfPageFormat format) async => pdf.save(),
//         name: 'invoice_${invoiceNoController.text.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}',
//       );
//
//       // Submit metadata to DB after layout generation processing handles successfully
//       await submitAndPrintBill(partyId, isSilent: true);
//       clearFormState();
//       Get.back();
//     } catch (e) {
//       Get.snackbar("Error", "Failed to download PDF: $e", snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
//   Future<void> sharePdf(String partyId) async {
//     if (!validateInvoiceSubmission()) return;
//
//     try {
//       final pdf = await generatePdfHelper();
//       final bytes = await pdf.save();
//
//       final String fileName = "invoice_${invoiceNoController.text.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}.pdf";
//
//       await Printing.sharePdf(
//         bytes: bytes,
//         filename: fileName,
//       );
//
//       await submitAndPrintBill(partyId, isSilent: true);
//       clearFormState();
//       Get.back();
//     } catch (e) {
//       Get.snackbar("Error", "Failed to share PDF: $e", snackPosition: SnackPosition.BOTTOM);
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../domain/usecases/invoice_usecases.dart';
import '../../data/models/invoice_item_model.dart';
import '../../domain/entities/bill_item_entity.dart';
import '../../data/repositories/invoice_repository_impl.dart';

class InvoiceController extends GetxController {
  late final CreateBillUseCase _createBillUseCase;
  late final GetBillsUseCase _getBillsUseCase;

  final RxString currentBusinessTitle = "Shree Ram Trading Co.".obs;
  final RxString selectedLanguage = "English".obs;

  final TextEditingController clientNameController = TextEditingController();
  final TextEditingController clientMobileController = TextEditingController();
  final TextEditingController clientAddressController = TextEditingController();
  final TextEditingController invoiceNoController = TextEditingController();
  final RxString invoiceDate = "".obs;

  final TextEditingController particularController = TextEditingController();
  final TextEditingController jodiController = TextEditingController();
  final TextEditingController boxController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  final RxList<InvoiceItemModel> invoiceItems = <InvoiceItemModel>[].obs;

  double get grandTotal => invoiceItems.fold(0.0, (sum, item) => sum + item.totalAmount);
  int get grandTotalJodi => invoiceItems.fold(0, (sum, item) => sum + item.jodiTotal.toInt());

  InvoiceController() {
    final invoiceRepo = InvoiceRepositoryImpl();
    _createBillUseCase = CreateBillUseCase(invoiceRepo);
    _getBillsUseCase = GetBillsUseCase(invoiceRepo);
  }

  @override
  void onInit() {
    super.onInit();
    invoiceDate.value = DateFormat('dd/MM/yyyy').format(DateTime.now());
  }

  String formatNumber(double value) {
    if (value == value.toInt()) {
      return NumberFormat('#,##,###').format(value.toInt());
    }
    return NumberFormat('#,##,###.00').format(value);
  }

  bool validateInvoiceSubmission() {
    if (clientNameController.text.trim().isEmpty) {
      showErrorSnackbar("Client Name Required", "Please enter or select a client/party name.");
      return false;
    }
    if (invoiceNoController.text.trim().isEmpty) {
      showErrorSnackbar("Invoice Number Required", "Please enter an invoice number before processing.");
      return false;
    }
    if (invoiceItems.isEmpty) {
      showErrorSnackbar("No Items Added", "Please add at least one item to the bill.");
      return false;
    }
    return true;
  }

  void showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
    );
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
      showErrorSnackbar("Invalid Details", "Please check all product metrics fields before adding.");
      return;
    }

    invoiceItems.add(InvoiceItemModel(
      particular: particular,
      jodi: jodi,
      box: box,
      rate: rate,
    ));

    particularController.clear();
    jodiController.clear();
    boxController.clear();
    rateController.clear();

    Get.back();
  }

  Future<pw.Document> generatePdfHelper() async {
    final pdf = pw.Document();
    final bool isGujarati = selectedLanguage.value == "Gujarati";

    // Issue #4 Fix: Fetch and assign fully supported Gujarati glyph unicode configurations
    pw.Font font = await PdfGoogleFonts.notoSansGujaratiRegular();
    pw.Font fontBold = await PdfGoogleFonts.notoSansGujaratiBold();

    if (!isGujarati) {
      font = pw.Font.helvetica();
      fontBold = pw.Font.helveticaBold();
    }

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return pw.Container(
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black, width: 1.5),
            ),
            child: pw.Column(
              crossAxisAlignment :pw.CrossAxisAlignment.stretch,
              children: [
                // Header Station Block
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  alignment: pw.Alignment.center,
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        isGujarati ? "શ્રી રામ ટ્રેડિંગ કો." : currentBusinessTitle.value,
                        style: pw.TextStyle(font: fontBold, fontSize: 24, color: PdfColors.black),
                        textAlign: pw.TextAlign.center,
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        "${isGujarati ? 'મોબાઈલ' : 'Mo'}: ${clientMobileController.text.isNotEmpty ? clientMobileController.text : '9313948865'}",
                        style: pw.TextStyle(font: font, fontSize: 11),
                      ),
                    ],
                  ),
                ),

                // Party Metadata Split Header Area
                pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                  ),
                  child: pw.Row(
                    children: [
                      pw.Expanded(
                        flex: 65,
                        child: pw.Container(
                          padding: const pw.EdgeInsets.all(8),
                          decoration: const pw.BoxDecoration(
                            border: pw.Border(right: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                          ),
                          child: pw.Column(
                            crossAxisAlignment :pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                  "${isGujarati ? 'ગ્રાહકનું નામ' : 'Party Name'} : ${clientNameController.text.toUpperCase()}",
                                  style: pw.TextStyle(font: fontBold, fontSize: 11)),
                              pw.SizedBox(height: 4),
                              pw.Text("${isGujarati ? 'સરનામું' : 'Address'} : ${clientAddressController.text.isNotEmpty ? clientAddressController.text : 'Rajkot, Gujarat'}", style: pw.TextStyle(font: font, fontSize: 10)),
                            ],
                          ),
                        ),
                      ),
                      pw.Expanded(
                        flex: 35,
                        child: pw.Container(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("${isGujarati ? 'બિલ નં' : 'Invoice No.'} : ${invoiceNoController.text}", style: pw.TextStyle(font: fontBold, fontSize: 10)),
                              pw.SizedBox(height: 6),
                              pw.Text("${isGujarati ? 'તારીખ' : 'Date'} : ${invoiceDate.value}", style: pw.TextStyle(font: fontBold, fontSize: 10)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Grid Headings & Items
                pw.Table(
                  border: const pw.TableBorder(
                    verticalInside: pw.BorderSide(color: PdfColors.black, width: 1.0),
                    bottom: pw.BorderSide(color: PdfColors.black, width: 1.5),
                  ),
                  columnWidths: const {
                    0: pw.FlexColumnWidth(8),
                    1: pw.FlexColumnWidth(32),
                    2: pw.FlexColumnWidth(12),
                    3: pw.FlexColumnWidth(12),
                    4: pw.FlexColumnWidth(16),
                    5: pw.FlexColumnWidth(14),
                    6: pw.FlexColumnWidth(18),
                  },
                  children: [
                    pw.TableRow(
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.grey100,
                        border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                      ),
                      children: [
                        _buildHeaderCell(isGujarati ? "ક્રમ" : "Sr No", fontBold),
                        _buildHeaderCell(isGujarati ? "વિગત" : "Particular", fontBold, align: pw.TextAlign.left),
                        _buildHeaderCell(isGujarati ? "જોડી" : "Jodi", fontBold),
                        _buildHeaderCell(isGujarati ? "બોક્સ" : "Box", fontBold),
                        _buildHeaderCell(isGujarati ? "કુલ જોડી" : "Total Jodi", fontBold),
                        _buildHeaderCell(isGujarati ? "ભાવ" : "Rate", fontBold),
                        _buildHeaderCell(isGujarati ? "રકમ" : "Amount", fontBold, align: pw.TextAlign.right),
                      ],
                    ),

                    ...List.generate(invoiceItems.length, (index) {
                      final item = invoiceItems[index];
                      return pw.TableRow(
                        children: [
                          _buildDataCell("${index + 1}", font),
                          _buildDataCell(item.particular, font, align: pw.TextAlign.left),
                          _buildDataCell("${item.jodi}", font),
                          _buildDataCell("${item.box}", font),
                          _buildDataCell("${item.jodiTotal.toInt()}", font),
                          _buildDataCell(formatNumber(item.rate), font),
                          _buildDataCell(formatNumber(item.totalAmount), font, align: pw.TextAlign.right),
                        ],
                      );
                    }),
                  ],
                ),

                // Issue #3 Fix: A pw.Spacer() forces the calculation block below straight down to the bottom
                pw.Spacer(),

                // Anchored Calculations Bottom Footer Block
                pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(top: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                  ),
                  child: pw.Row(
                    children: [
                      pw.Expanded(
                        flex: 65,
                        child: pw.Container(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          alignment: pw.Alignment.centerRight,
                          decoration: const pw.BoxDecoration(
                            border: pw.Border(right: pw.BorderSide(color: PdfColors.black, width: 1.5)),
                          ),
                          child: pw.Text(
                            "${isGujarati ? 'કુલ જોડી (Total Jodi)' : 'Total Jodi'} : $grandTotalJodi",
                            style: pw.TextStyle(font: fontBold, fontSize: 12),
                          ),
                        ),
                      ),
                      pw.Expanded(
                        flex: 35,
                        child: pw.Container(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          alignment: pw.Alignment.centerRight,
                          child: pw.Text(
                            "${isGujarati ? 'કુલ રકમ' : 'Grand Total'} : ${formatNumber(grandTotal)}",
                            style: pw.TextStyle(font: fontBold, fontSize: 13),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    return pdf;
  }

  pw.Widget _buildHeaderCell(String text, pw.Font font, {pw.TextAlign align = pw.TextAlign.center}) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 10), textAlign: align),
    );
  }

  pw.Widget _buildDataCell(String text, pw.Font font, {pw.TextAlign align = pw.TextAlign.center}) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 10), textAlign: align),
    );
  }

  Future<void> submitAndPrintBill(String partyId, {bool isSilent = false}) async {
    try {
      final List<BillItemEntity> billItems = invoiceItems.map((item) => BillItemEntity(
        billItemId: '',
        billId: '',
        itemName: item.particular,
        quantity: item.jodiTotal.toDouble(),
        rate: item.rate,
        amount: item.totalAmount,
        createdAt: DateTime.now(),
      )).toList();

      final double totalAmount = grandTotal;

      await _createBillUseCase(CreateBillParams(
        businessId: 'BIZ001',
        partyId: partyId,
        billNumber: invoiceNoController.text.trim(),
        billType: 'Standard',
        subtotal: totalAmount,
        discountAmount: 0.0,
        taxAmount: 0.0,
        totalAmount: totalAmount,
        notes: 'Generated via Invoice Screen',
        createdBy: 'USR001',
        items: billItems,
      ));

      if (!isSilent) {
        Get.snackbar(
          "Bill Saved",
          "Invoice #${invoiceNoController.text} was generated successfully.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xff0F766E),
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        clearFormState();
      }
    } catch (e) {
      if (!isSilent) {
        Get.snackbar("Error", "Failed to save bill: $e", snackPosition: SnackPosition.BOTTOM);
      }
    }
  }

  void clearFormState() {
    invoiceItems.clear();
    invoiceNoController.clear();
    clientNameController.clear();
    clientMobileController.clear();
    clientAddressController.clear();
  }

  Future<void> savePdfLocally(String partyId) async {
    if (!validateInvoiceSubmission()) return;

    try {
      final pdf = await generatePdfHelper();

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save(),
        name: 'invoice_${invoiceNoController.text.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}',
      );

      await submitAndPrintBill(partyId, isSilent: true);
      clearFormState();
      Get.back();
    } catch (e) {
      Get.snackbar("Error", "Failed to download PDF: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> sharePdf(String partyId) async {
    if (!validateInvoiceSubmission()) return;

    try {
      final pdf = await generatePdfHelper();
      final bytes = await pdf.save();

      final String fileName = "invoice_${invoiceNoController.text.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}.pdf";

      await Printing.sharePdf(
        bytes: bytes,
        filename: fileName,
      );

      await submitAndPrintBill(partyId, isSilent: true);
      clearFormState();
      Get.back();
    } catch (e) {
      Get.snackbar("Error", "Failed to share PDF: $e", snackPosition: SnackPosition.BOTTOM);
    }
  }
}