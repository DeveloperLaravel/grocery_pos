/// Shared by the domain preview and the final transactional database check.
enum PostingAction { post, reverse }

PostingAction? manualPostingAction({
  required String sourceType,
  required int? sourceId,
  required String status,
  required bool isReversal,
}) {
  if (sourceType != 'manual' || sourceId != null || isReversal) return null;
  return switch (status) {
    'draft' => PostingAction.post,
    'posted' => PostingAction.reverse,
    _ => null,
  };
}

bool validJournalAmounts(int debit, int credit) =>
    debit >= 0 && credit >= 0 && ((debit > 0) != (credit > 0));

typedef PostingLine = ({int accountId, int debit, int credit});

int checkJournal(List<PostingLine> lines) {
  var debit = 0;
  var credit = 0;
  for (final line in lines) {
    if (line.accountId <= 0 || !validJournalAmounts(line.debit, line.credit)) {
      throw ArgumentError('سطر قيد غير صالح');
    }
    debit += line.debit;
    credit += line.credit;
    if (debit < 0 || credit < 0) throw ArgumentError('تجاوز حد المبلغ');
  }
  if (debit != credit ||
      debit == 0 ||
      lines.map((line) => line.accountId).toSet().length < 2) {
    throw ArgumentError('القيد غير متوازن أو غير مكتمل');
  }
  return debit;
}
