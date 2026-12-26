import 'package:fpdart/fpdart.dart';

import '../entities/journal_entry.dart';

abstract class JournalEntryRepository {
  // CRUD
  TaskEither<String, int> insertEntry(
    JournalEntry entry,
  );

  TaskEither<String, bool> updateEntry(
    int id,
    JournalEntry entry,
  );

  TaskEither<String, int> deleteDraft(int id);

  // Queries
  TaskEither<String, List<JournalEntry>> getAllEntries();

  Stream<Either<String, List<JournalEntry>>> watchAllEntries();

  TaskEither<String, JournalEntry?> getEntryById(int id);

  TaskEither<String, JournalEntry?> getEntryByNumber(
    String number,
  );

  TaskEither<String, List<JournalEntry>> getEntriesByStatus(
    String status,
  );

  TaskEither<String, List<JournalEntry>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  );
  TaskEither<String, int> changePosting(int id,
      {required bool reverse, required String reason});
}
