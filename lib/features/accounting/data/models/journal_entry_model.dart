final class JournalEntryModel {
  final int id;
  final String entryNumber;
  final DateTime entryDate;
  final String description;
  final String? referenceNumber;
  final String sourceType;
  final int? sourceId;
  final String status;
  final int totalDebit;
  final int totalCredit;
  final int? reversedEntryId;
  final bool isReversal;
  final int? createdBy;
  final int? postedBy;
  final DateTime? postedAt;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const JournalEntryModel({
    required this.id,
    required this.entryNumber,
    required this.entryDate,
    required this.description,
    required this.referenceNumber,
    required this.sourceType,
    required this.sourceId,
    required this.status,
    required this.totalDebit,
    required this.totalCredit,
    required this.reversedEntryId,
    required this.isReversal,
    required this.createdBy,
    required this.postedBy,
    required this.postedAt,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
}
