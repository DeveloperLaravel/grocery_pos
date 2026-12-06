
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/journal_entry_line.dart';
import '../../repositories/journal_entry_line_repository.dart';

@lazySingleton
class InsertJournalEntryLine {
  final JournalEntryLineRepository _repository;

  InsertJournalEntryLine(this._repository);

  TaskEither<String, int> call(JournalEntryLine line) {
    return _repository.insertLine(line);
  }
}

@lazySingleton
class InsertJournalEntryLines {
  final JournalEntryLineRepository _repository;

  InsertJournalEntryLines(this._repository);

  TaskEither<String, Unit> call(
    List<JournalEntryLine> lines,
  ) {
    return _repository.insertLines(lines);
  }
}

@lazySingleton
class GetJournalEntryLines {
  final JournalEntryLineRepository _repository;

  GetJournalEntryLines(this._repository);

  TaskEither<String, List<JournalEntryLine>> call(int entryId) {
    return _repository.getLinesByEntry(entryId);
  }
}

@lazySingleton
class WatchJournalEntryLines {
  final JournalEntryLineRepository _repository;

  WatchJournalEntryLines(this._repository);

  Stream<Either<String, List<JournalEntryLine>>> call(
    int entryId,
  ) {
    return _repository.watchLinesByEntry(entryId);
  }
}

@lazySingleton
class DeleteJournalEntryLines {
  final JournalEntryLineRepository _repository;

  DeleteJournalEntryLines(this._repository);

  TaskEither<String, int> call(int entryId) {
    return _repository.deleteLinesByEntry(entryId);
  }
}

@lazySingleton
class GetJournalEntryTotalDebit {
  final JournalEntryLineRepository _repository;

  GetJournalEntryTotalDebit(this._repository);

  TaskEither<String, int> call(int entryId) {
    return _repository.getTotalDebit(entryId);
  }
}

@lazySingleton
class GetJournalEntryTotalCredit {
  final JournalEntryLineRepository _repository;

  GetJournalEntryTotalCredit(this._repository);

  TaskEither<String, int> call(int entryId) {
    return _repository.getTotalCredit(entryId);
  }
}
