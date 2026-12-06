
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/accounting/journal_entry_lines_dao.dart';
import 'journal_entry_line_local_datasource.dart';

@LazySingleton(as: JournalEntryLineLocalDataSource)
class JournalEntryLineLocalDataSourceImpl
    implements JournalEntryLineLocalDataSource {
  final JournalEntryLinesDao _dao;

  JournalEntryLineLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertLine(JournalEntryLinesCompanion line) {
    return _dao.insertLine(line);
  }

  @override
  Future<void> insertLines(
    List<JournalEntryLinesCompanion> lines,
  ) {
    return _dao.insertLines(lines);
  }

  @override
  Future<List<JournalEntryLineDb>> getLinesByEntry(int entryId) {
    return _dao.getLinesByEntry(entryId);
  }

  @override
  Stream<List<JournalEntryLineDb>> watchLinesByEntry(int entryId) {
    return _dao.watchLinesByEntry(entryId);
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
