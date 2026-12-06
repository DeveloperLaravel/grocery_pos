
import 'package:freezed_annotation/freezed_annotation.dart';

part 'journal_entry_line.freezed.dart';

@freezed
abstract class JournalEntryLine with _$JournalEntryLine {
  const factory JournalEntryLine({
    required int id,
    required int journalEntryId,
    required int accountId,
    required int lineNumber,
    String? description,
    required int debitAmount,
    required int creditAmount,
    String? partyType,
    int? partyId,
    int? costCenterId,
    required DateTime createdAt,
  }) = _JournalEntryLine;

  const JournalEntryLine._();

  bool get isDebit => debitAmount > 0;

  bool get isCredit => creditAmount > 0;

  bool get isValid =>
      debitAmount >= 0 &&
      creditAmount >= 0 &&
      !(debitAmount > 0 && creditAmount > 0) &&
      (debitAmount > 0 || creditAmount > 0);
}
