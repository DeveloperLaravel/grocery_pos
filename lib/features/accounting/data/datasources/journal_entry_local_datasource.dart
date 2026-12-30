import '../models/journal_entry_model.dart';

abstract class JournalEntryLocalDataSource {
  Future<int> insertEntry(JournalEntryModel entry);

  Future<bool> updateEntry(int id, JournalEntryModel entry);

  Future<int> deleteDraft(int id);

  Future<List<JournalEntryModel>> getAllEntries();

  Stream<List<JournalEntryModel>> watchAllEntries();

  Future<JournalEntryModel?> getEntryById(int id);

  Future<JournalEntryModel?> getEntryByNumber(String number);

  Future<List<JournalEntryModel>> getEntriesByStatus(String status);

  Future<List<JournalEntryModel>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  );
  Future<int> changePosting(
    int id, {
    required bool reverse,
    required String reason,
  });
}
