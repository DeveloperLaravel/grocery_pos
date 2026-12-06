
import 'package:freezed_annotation/freezed_annotation.dart';

part 'journal_entry.freezed.dart';

@freezed
abstract class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required int id,
    required String entryNumber,
    required DateTime entryDate,
    required String description,
    String? referenceNumber,
    required String sourceType,
    int? sourceId,
    required String status,
    required int totalDebit,
    required int totalCredit,
    int? reversedEntryId,
    required bool isReversal,
    int? createdBy,
    int? postedBy,
    DateTime? postedAt,
    String? notes,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _JournalEntry;

  const JournalEntry._();

  bool get isDraft => status == 'draft';

  bool get isPosted => status == 'posted';

  bool get isReversed => status == 'reversed';

  bool get isBalanced =>
      totalDebit == totalCredit;

  int get difference =>
      totalDebit - totalCredit;
}
