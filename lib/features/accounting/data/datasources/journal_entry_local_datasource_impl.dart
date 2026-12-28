import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/accounting/journal_entries_dao.dart';
import 'journal_entry_local_datasource.dart';

@LazySingleton(as: JournalEntryLocalDataSource)
class JournalEntryLocalDataSourceImpl implements JournalEntryLocalDataSource {
  final JournalEntriesDao _dao;

  JournalEntryLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertEntry(JournalEntriesCompanion entry) {
    return _dao.insertEntry(entry);
  }

  @override
  Future<bool> updateEntry(
    int id,
    JournalEntriesCompanion entry,
  ) {
    return _dao.updateEntry(id, entry);
  }

  @override
  Future<int> deleteDraft(int id) {
    return _dao.deleteDraft(id);
  }

  @override
  Future<List<JournalEntryDb>> getAllEntries() {
    return _dao.getAllEntries();
  }

  @override
  Stream<List<JournalEntryDb>> watchAllEntries() {
    return _dao.watchAllEntries();
  }

  @override
  Future<JournalEntryDb?> getEntryById(int id) {
    return _dao.getEntryById(id);
  }

  @override
  Future<JournalEntryDb?> getEntryByNumber(String number) {
    return _dao.getEntryByNumber(number);
  }

  @override
  Future<List<JournalEntryDb>> getEntriesByStatus(String status) {
    return _dao.getEntriesByStatus(status);
  }

  @override
  Future<List<JournalEntryDb>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  ) {
    return _dao.getEntriesByDateRange(from, to);
  }

  @override
  Future<int> changePosting(int id,
          {required bool reverse, required String reason}) =>
      _dao.changePosting(id, reverse: reverse, reason: reason);
}
