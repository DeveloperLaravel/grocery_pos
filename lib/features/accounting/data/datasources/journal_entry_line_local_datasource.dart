import '../models/journal_entry_line_model.dart';

abstract class JournalEntryLineLocalDataSource {
  Future<int> insertLine(JournalEntryLineModel line);

  Future<void> insertLines(List<JournalEntryLineModel> lines);

  Future<List<JournalEntryLineModel>> getLinesByEntry(int entryId);

  Stream<List<JournalEntryLineModel>> watchLinesByEntry(int entryId);

  Future<int> deleteLinesByEntry(int entryId);

  Future<int> getTotalDebit(int entryId);

  Future<int> getTotalCredit(int entryId);
}
