
import '../../../../core/database/app_database.dart';

abstract class JournalEntryLineLocalDataSource {
  Future<int> insertLine(JournalEntryLinesCompanion line);

  Future<void> insertLines(
    List<JournalEntryLinesCompanion> lines,
  );

  Future<List<JournalEntryLineDb>> getLinesByEntry(int entryId);

  Stream<List<JournalEntryLineDb>> watchLinesByEntry(int entryId);

  Future<int> deleteLinesByEntry(int entryId);

  Future<int> getTotalDebit(int entryId);

  Future<int> getTotalCredit(int entryId);
}
