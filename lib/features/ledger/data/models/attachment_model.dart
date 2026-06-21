import '../../domain/entities/attachment_entity.dart';

class AttachmentModel extends AttachmentEntity {
  AttachmentModel({
    required super.attachmentId,
    required super.businessId,
    super.partyId,
    super.sessionId,
    super.billId,
    super.amountEntryId,
    required super.fileName,
    required super.fileUrl,
    required super.fileType,
    required super.fileSize,
    required super.isDeleted,
    required super.uploadedByUserId,
    required super.uploadedAt,
  });

  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    final dbFileType = json['file_type']?.toString().toLowerCase() ?? 'image';

    return AttachmentModel(
      attachmentId: json['attachment_id']?.toString() ?? '',
      businessId: json['business_id']?.toString() ?? '',
      partyId: json['party_id']?.toString(),
      sessionId: json['session_id']?.toString(),
      billId: json['bill_id']?.toString(),
      amountEntryId: json['amount_entry_id']?.toString(),
      fileName: json['file_name'] as String? ?? '',
      fileUrl: json['file_url'] as String? ?? '',
      fileType: dbFileType,
      fileSize: (json['file_size'] as num?)?.toInt() ?? 0,
      isDeleted: (json['is_deleted'] is bool)
          ? json['is_deleted'] as bool
          : (json['is_deleted'] == 1 || json['is_deleted'] == 'true' || json['is_deleted'] == true),
      uploadedByUserId: json['uploaded_by_user_id']?.toString() ?? json['uploaded_by']?.toString() ?? '',
      uploadedAt: json['uploaded_at'] is DateTime
          ? json['uploaded_at'] as DateTime
          : DateTime.parse(json['uploaded_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'attachment_id': attachmentId,
      'business_id': businessId,
      'party_id': partyId,
      'session_id': sessionId,
      'bill_id': billId,
      'amount_entry_id': amountEntryId,
      'file_name': fileName,
      'file_url': fileUrl,
      'file_type': fileType.toUpperCase(),
      'file_size': fileSize,
      'is_deleted': isDeleted ? 1 : 0,
      'uploaded_by_user_id': uploadedByUserId,
      'uploaded_at': uploadedAt.toIso8601String(),
    };
  }
}
