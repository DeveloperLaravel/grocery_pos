import 'ledger_result.dart';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/journal_entry_line.dart';
import '../../domain/repositories/journal_entry_line_repository.dart';
import '../datasources/journal_entry_line_local_datasource.dart';
import '../mappers/journal_entry_line_mapper.dart';

@LazySingleton(as: JournalEntryLineRepository)
class JournalEntryLineRepositoryImpl implements JournalEntryLineRepository {
  final JournalEntryLineLocalDataSource _local;

  JournalEntryLineRepositoryImpl(this._local);

  @override
  TaskEither<String, int> insertLine(JournalEntryLine line) {
    return TaskEither.tryCatch(
      () => _local.insertLine(JournalEntryLineMapper.toModel(line)),
      ledgerStorageError,
    );
  }

  @override
  TaskEither<String, Unit> insertLines(List<JournalEntryLine> lines) {
    return TaskEither.tryCatch(() async {
      await _local.insertLines(
        lines.map(JournalEntryLineMapper.toModel).toList(),
      );
      return unit;
    }, ledgerStorageError);
  }

  @override
  TaskEither<String, List<JournalEntryLine>> getLinesByEntry(int entryId) {
    return TaskEither.tryCatch(() async {
      final result = await _local.getLinesByEntry(entryId);
      return result.map(JournalEntryLineMapper.toEntity).toList();
    }, ledgerStorageError);
  }

  @override
  Stream<Either<String, List<JournalEntryLine>>> watchLinesByEntry(
    int entryId,
  ) {
    return watchLedger(
      () => _local.watchLinesByEntry(entryId),
      JournalEntryLineMapper.toEntity,
    );
  }

  @override
  TaskEither<String, int> deleteLinesByEntry(int entryId) {
    return TaskEither.tryCatch(
      () => _local.deleteLinesByEntry(entryId),
      ledgerStorageError,
    );
  }

  @override
  TaskEither<String, int> getTotalDebit(int entryId) {
    return TaskEither.tryCatch(
      () => _local.getTotalDebit(entryId),
      ledgerStorageError,
    );
  }

  @override
  TaskEither<String, int> getTotalCredit(int entryId) {
    return TaskEither.tryCatch(
      () => _local.getTotalCredit(entryId),
      ledgerStorageError,
    );
  }
}
