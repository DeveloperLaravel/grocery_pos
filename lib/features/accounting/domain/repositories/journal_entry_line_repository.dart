
import 'package:fpdart/fpdart.dart';

import '../entities/journal_entry_line.dart';

abstract class JournalEntryLineRepository {
  TaskEither<String, int> insertLine(
    JournalEntryLine line,
  );

  TaskEither<String, Unit> insertLines(
    List<JournalEntryLine> lines,
  );

  TaskEither<String, List<JournalEntryLine>> getLinesByEntry(
    int entryId,
  );

  Stream<Either<String, List<JournalEntryLine>>> watchLinesByEntry(
    int entryId,
  );

  TaskEither<String, int> deleteLinesByEntry(
    int entryId,
  );

  TaskEither<String, int> getTotalDebit(int entryId);

  TaskEither<String, int> getTotalCredit(int entryId);
}
