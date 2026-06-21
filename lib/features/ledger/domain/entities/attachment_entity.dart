class AttachmentEntity {
  final String attachmentId;
  final String businessId;
  final String? partyId;
  final String? sessionId;
  final String? billId;
  final String? amountEntryId;
  final String fileName;
  final String fileUrl;
  final String fileType; // 'image', 'pdf', etc.
  final int fileSize;
  final bool isDeleted;
  final String uploadedByUserId;
  final DateTime uploadedAt;

  AttachmentEntity({
    required this.attachmentId,
    required this.businessId,
    this.partyId,
    this.sessionId,
    this.billId,
    this.amountEntryId,
    required this.fileName,
    required this.fileUrl,
    required this.fileType,
    required this.fileSize,
    required this.isDeleted,
    required this.uploadedByUserId,
    required this.uploadedAt,
  });
}
