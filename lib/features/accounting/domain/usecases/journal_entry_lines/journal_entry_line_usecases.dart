import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/journal_entry_line.dart';
import '../../repositories/journal_entry_line_repository.dart';

/// Draft lines may be incomplete as a group. Balance is checked at posting.
String? validateDraftLines(List<JournalEntryLine> lines) {
  if (lines.isEmpty) return 'يجب إضافة سطر واحد على الأقل';
  final entry = lines.first.journalEntryId;
  final numbers = <int>{};
  for (final line in lines) {
    if (line.journalEntryId != entry) {
      return 'لا يمكن إضافة تفاصيل لأكثر من قيد في نفس العملية';
    }
    if (entry <= 0 ||
        line.accountId <= 0 ||
        line.lineNumber <= 0 ||
        !line.isValid) {
      return 'سطر قيد غير صالح';
    }
    if (!numbers.add(line.lineNumber)) return 'رقم البند مكرر';
  }
  return null;
}

@lazySingleton
class InsertJournalEntryLine {
  final JournalEntryLineRepository _repository;

  InsertJournalEntryLine(this._repository);

  TaskEither<String, int> call(JournalEntryLine line) {
    final issue = validateDraftLines([line]);
    if (issue != null) return TaskEither<String, int>.left(issue);
    return _repository.insertLine(line);
  }
}

@lazySingleton
class InsertJournalEntryLines {
  final JournalEntryLineRepository _repository;

  InsertJournalEntryLines(this._repository);

  TaskEither<String, Unit> call(List<JournalEntryLine> lines) {
    final snapshot = List<JournalEntryLine>.unmodifiable(lines);
    final issue = validateDraftLines(snapshot);
    if (issue != null) return TaskEither<String, Unit>.left(issue);
    return _repository.insertLines(snapshot);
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

  Stream<Either<String, List<JournalEntryLine>>> call(int entryId) {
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
