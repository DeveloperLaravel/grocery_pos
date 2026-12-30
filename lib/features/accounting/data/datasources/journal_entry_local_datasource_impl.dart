import '../mappers/journal_entry_storage_mapper.dart';
import 'package:injectable/injectable.dart';

import '../models/journal_entry_model.dart';
import '../../../../core/database/daos/accounting/journal_entries_dao.dart';
import 'journal_entry_local_datasource.dart';

@LazySingleton(as: JournalEntryLocalDataSource)
class JournalEntryLocalDataSourceImpl implements JournalEntryLocalDataSource {
  final JournalEntriesDao _dao;

  JournalEntryLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertEntry(JournalEntryModel entry) {
    return _dao.insertEntry(JournalEntryStorageMapper.write(entry));
  }

  @override
  Future<bool> updateEntry(int id, JournalEntryModel entry) {
    return _dao.updateEntry(id, JournalEntryStorageMapper.write(entry));
  }

  @override
  Future<int> deleteDraft(int id) {
    return _dao.deleteDraft(id);
  }

  @override
  Future<List<JournalEntryModel>> getAllEntries() {
    return _dao.getAllEntries().then(
      (rows) =>
          rows.map(JournalEntryStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Stream<List<JournalEntryModel>> watchAllEntries() {
    return _dao.watchAllEntries().map(
      (rows) =>
          rows.map(JournalEntryStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Future<JournalEntryModel?> getEntryById(int id) {
    return _dao
        .getEntryById(id)
        .then(
          (rows) => rows == null ? null : JournalEntryStorageMapper.read(rows),
        );
  }

  @override
  Future<JournalEntryModel?> getEntryByNumber(String number) {
    return _dao
        .getEntryByNumber(number)
        .then(
          (rows) => rows == null ? null : JournalEntryStorageMapper.read(rows),
        );
  }

  @override
  Future<List<JournalEntryModel>> getEntriesByStatus(String status) {
    return _dao
        .getEntriesByStatus(status)
        .then(
          (rows) =>
              rows.map(JournalEntryStorageMapper.read).toList(growable: false),
        );
  }

  @override
  Future<List<JournalEntryModel>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  ) {
    return _dao
        .getEntriesByDateRange(from, to)
        .then(
          (rows) =>
              rows.map(JournalEntryStorageMapper.read).toList(growable: false),
        );
  }

  @override
  Future<int> changePosting(
    int id, {
    required bool reverse,
    required String reason,
  }) => _dao.changePosting(id, reverse: reverse, reason: reason);
}
