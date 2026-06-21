import 'amount_entry_model.dart';
import 'attachment_model.dart';

class LedgerEntry {
  final String id; // Matches entry_id
  final String type; // 'got' or 'get'
  final double amount;
  final DateTime date;
  final String desc;
  final String partnerName; // Maps to created_by
  final String paymentMode; // Maps to notes prefix or defaults
  final bool hasImage; // Maps to attachments with file_type = image
  final bool hasPdf; // Maps to attachments with file_type = pdf
  
  // Keep original references for detail screens
  final AmountEntryModel? originalModel;
  final List<AttachmentModel> attachments;

  LedgerEntry({
    required this.id,
    required this.type,
    required this.amount,
    required this.date,
    required this.desc,
    required this.partnerName,
    required this.paymentMode,
    required this.hasImage,
    required this.hasPdf,
    this.originalModel,
    this.attachments = const [],
  });

  factory LedgerEntry.fromModels(AmountEntryModel entry, List<AttachmentModel> entryAttachments) {
    bool hasImg = false;
    bool hasPdfDoc = false;
    for (var att in entryAttachments) {
      if (att.fileType == 'image') {
        hasImg = true;
      } else if (att.fileType == 'pdf') {
        hasPdfDoc = true;
      }
    }
    
    // Parse payment mode if saved in notes, e.g. "Cash - description"
    String payMode = "Cash";
    if (entry.notes.startsWith("Bank -")) {
      payMode = "Online Bank";
    }

    return LedgerEntry(
      id: entry.entryId,
      type: entry.entryType,
      amount: entry.amount,
      date: entry.entryDate,
      desc: entry.notes,
      partnerName: entry.createdByUserId,
      paymentMode: payMode,
      hasImage: hasImg,
      hasPdf: hasPdfDoc,
      originalModel: entry,
      attachments: entryAttachments,
    );
  }
}
