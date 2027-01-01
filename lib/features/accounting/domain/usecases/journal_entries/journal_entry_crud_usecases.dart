import '../../entities/journal_review.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/journal_entry.dart';
import '../../repositories/journal_entry_repository.dart';

String? validateDraftEntry(JournalEntry entry) {
  if (!entry.isDraft || entry.isReversal || entry.reversedEntryId != null) {
    return 'لا يجوز اعتماد أو عكس القيد بتعديل مباشر';
  }
  if (entry.totalDebit < 0 || entry.totalCredit < 0) {
    return 'قيمة مالية غير صالحة';
  }
  if (entry.entryNumber.trim().isEmpty) return 'أدخل رقم القيد';
  return null;
}

@lazySingleton
class InsertJournalEntry {
  final JournalEntryRepository _repository;

  InsertJournalEntry(this._repository);

  TaskEither<String, int> call(JournalEntry entry) {
    final issue = validateDraftEntry(entry);
    if (issue != null) return TaskEither<String, int>.left(issue);
    return _repository.insertEntry(entry);
  }
}

@lazySingleton
class UpdateJournalEntry {
  final JournalEntryRepository _repository;

  UpdateJournalEntry(this._repository);

  TaskEither<String, bool> call({
    required int id,
    required JournalEntry entry,
  }) {
    final issue = validateDraftEntry(entry);
    if (issue != null) return TaskEither<String, bool>.left(issue);
    return _repository.updateEntry(id, entry);
  }
}

@lazySingleton
class DeleteJournalEntryDraft {
  final JournalEntryRepository _repository;

  DeleteJournalEntryDraft(this._repository);

  TaskEither<String, int> call(int id) {
    return _repository.deleteDraft(id);
  }
}

@lazySingleton
class ChangeJournalPosting {
  final JournalEntryRepository repository;
  ChangeJournalPosting(this.repository);

  TaskEither<String, int> call(
    int id, {
    required bool reverse,
    required String reason,
  }) {
    if (id <= 0) return TaskEither<String, int>.left('رقم القيد غير صالح');
    final issue = reverse ? JournalReview.reasonError(reason) : null;
    if (issue != null) return TaskEither<String, int>.left(issue);
    return repository.changePosting(
      id,
      reverse: reverse,
      reason: reason.trim(),
    );
  }
}
