import '../mappers/journal_entry_line_storage_mapper.dart';
import 'package:injectable/injectable.dart';

import '../models/journal_entry_line_model.dart';
import '../../../../core/database/daos/accounting/journal_entry_lines_dao.dart';
import 'journal_entry_line_local_datasource.dart';

@LazySingleton(as: JournalEntryLineLocalDataSource)
class JournalEntryLineLocalDataSourceImpl
    implements JournalEntryLineLocalDataSource {
  final JournalEntryLinesDao _dao;

  JournalEntryLineLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertLine(JournalEntryLineModel line) {
    return _dao.insertLine(JournalEntryLineStorageMapper.write(line));
  }

  @override
  Future<void> insertLines(List<JournalEntryLineModel> lines) {
    return _dao.insertLines(
      lines.map(JournalEntryLineStorageMapper.write).toList(growable: false),
    );
  }

  @override
  Future<List<JournalEntryLineModel>> getLinesByEntry(int entryId) {
    return _dao
        .getLinesByEntry(entryId)
        .then(
          (rows) => rows
              .map(JournalEntryLineStorageMapper.read)
              .toList(growable: false),
        );
  }

  @override
  Stream<List<JournalEntryLineModel>> watchLinesByEntry(int entryId) {
    return _dao
        .watchLinesByEntry(entryId)
        .map(
          (rows) => rows
              .map(JournalEntryLineStorageMapper.read)
              .toList(growable: false),
        );
  }

  @override
  Future<int> deleteLinesByEntry(int entryId) {
    return _dao.deleteLinesByEntry(entryId);
  }

  @override
  Future<int> getTotalDebit(int entryId) {
    return _dao.getTotalDebit(entryId);
  }

  @override
  Future<int> getTotalCredit(int entryId) {
    return _dao.getTotalCredit(entryId);
  }
}
