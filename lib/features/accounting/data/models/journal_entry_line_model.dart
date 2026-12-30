final class JournalEntryLineModel {
  final int id;
  final int journalEntryId;
  final int accountId;
  final int lineNumber;
  final String? description;
  final int debitAmount;
  final int creditAmount;
  final String? partyType;
  final int? partyId;
  final int? costCenterId;
  final DateTime createdAt;
  const JournalEntryLineModel({
    required this.id,
    required this.journalEntryId,
    required this.accountId,
    required this.lineNumber,
    required this.description,
    required this.debitAmount,
    required this.creditAmount,
    required this.partyType,
    required this.partyId,
    required this.costCenterId,
    required this.createdAt,
  });
}
