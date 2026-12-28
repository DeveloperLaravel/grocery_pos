import '../../../../core/database/app_database.dart';

abstract class JournalEntryLocalDataSource {
  Future<int> insertEntry(JournalEntriesCompanion entry);

  Future<bool> updateEntry(
    int id,
    JournalEntriesCompanion entry,
  );

  Future<int> deleteDraft(int id);

  Future<List<JournalEntryDb>> getAllEntries();

  Stream<List<JournalEntryDb>> watchAllEntries();

  Future<JournalEntryDb?> getEntryById(int id);

  Future<JournalEntryDb?> getEntryByNumber(String number);

  Future<List<JournalEntryDb>> getEntriesByStatus(String status);

  Future<List<JournalEntryDb>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  );
  Future<int> changePosting(int id,
      {required bool reverse, required String reason});
}
