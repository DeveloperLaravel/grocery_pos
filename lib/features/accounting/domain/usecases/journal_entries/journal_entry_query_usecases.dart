import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/journal_entry.dart';
import '../../repositories/journal_entry_repository.dart';

@lazySingleton
class GetAllJournalEntries {
  final JournalEntryRepository _repository;

  GetAllJournalEntries(this._repository);

  TaskEither<String, List<JournalEntry>> call() {
    return _repository.getAllEntries();
  }
}

@lazySingleton
class WatchAllJournalEntries {
  final JournalEntryRepository _repository;

  WatchAllJournalEntries(this._repository);

  Stream<Either<String, List<JournalEntry>>> call() {
    return _repository.watchAllEntries();
  }
}

@lazySingleton
class GetJournalEntryById {
  final JournalEntryRepository _repository;

  GetJournalEntryById(this._repository);

  TaskEither<String, JournalEntry?> call(int id) {
    return _repository.getEntryById(id);
  }
}

@lazySingleton
class GetJournalEntryByNumber {
  final JournalEntryRepository _repository;

  GetJournalEntryByNumber(this._repository);

  TaskEither<String, JournalEntry?> call(String number) {
    return _repository.getEntryByNumber(number);
  }
}

@lazySingleton
class GetJournalEntriesByStatus {
  final JournalEntryRepository _repository;

  GetJournalEntriesByStatus(this._repository);

  TaskEither<String, List<JournalEntry>> call(String status) {
    return _repository.getEntriesByStatus(status);
  }
}

@lazySingleton
class GetJournalEntriesByDateRange {
  final JournalEntryRepository _repository;

  GetJournalEntriesByDateRange(this._repository);

  TaskEither<String, List<JournalEntry>> call({
    required DateTime from,
    required DateTime to,
  }) {
    if (to.isBefore(from)) {
      return TaskEither<String, List<JournalEntry>>.left(
        'نطاق التاريخ غير صالح',
      );
    }
    return _repository.getEntriesByDateRange(from, to);
  }
}
