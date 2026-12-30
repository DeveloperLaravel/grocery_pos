import '../../../../core/utils/sale_posting.dart' show checkJournal;
import 'journal_entry.dart';
import 'journal_entry_line.dart';

enum PostingAction { post, reverse }

extension PostingEligibility on JournalEntry {
  PostingAction? get availableAction {
    if (sourceType != 'manual' || sourceId != null || isReversal) return null;
    if (isDraft) return PostingAction.post;
    if (isPosted) return PostingAction.reverse;
    return null;
  }
}

final class JournalReview {
  final int debit;
  final int credit;
  final bool balanced;
  const JournalReview._(this.debit, this.credit, this.balanced);
  factory JournalReview.of(List<JournalEntryLine> lines) {
    final entries = lines
        .map(
          (e) => (
            accountId: e.accountId,
            debit: e.debitAmount,
            credit: e.creditAmount,
          ),
        )
        .toList(growable: false);
    try {
      final total = checkJournal(entries);
      return JournalReview._(total, total, true);
    } on ArgumentError {
      return JournalReview._(
        lines.fold<int>(0, (v, e) => v + e.debitAmount),
        lines.fold<int>(0, (v, e) => v + e.creditAmount),
        false,
      );
    }
  }
  static String? reasonError(String? reason) =>
      (reason ?? '').trim().isEmpty ? 'اكتب سبب عكس القيد' : null;
}
