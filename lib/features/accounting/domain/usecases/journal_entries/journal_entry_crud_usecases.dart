import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/journal_entry.dart';
import '../../repositories/journal_entry_repository.dart';

@lazySingleton
class InsertJournalEntry {
  final JournalEntryRepository _repository;

  InsertJournalEntry(this._repository);

  TaskEither<String, int> call(JournalEntry entry) {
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

@injectable
class ChangeJournalPosting {
  final JournalEntryRepository repository;
  ChangeJournalPosting(this.repository);

  TaskEither<String, int> call(int id,
          {required bool reverse, required String reason}) =>
      repository.changePosting(id, reverse: reverse, reason: reason.trim());
}
