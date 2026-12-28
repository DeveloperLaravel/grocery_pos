import 'dart:async';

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
      () => _local.insertLine(
        JournalEntryLineMapper.toCompanion(line),
      ),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Unit> insertLines(
    List<JournalEntryLine> lines,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _local.insertLines(
          lines.map(JournalEntryLineMapper.toCompanion).toList(),
        );
        return unit;
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<JournalEntryLine>> getLinesByEntry(
    int entryId,
  ) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getLinesByEntry(entryId);
        return result.map(JournalEntryLineMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  Stream<Either<String, List<JournalEntryLine>>> watchLinesByEntry(
    int entryId,
  ) {
    return _local.watchLinesByEntry(entryId).transform(
          StreamTransformer.fromHandlers(
            handleData: (data, sink) {
              sink.add(
                Either.right(
                  data.map(JournalEntryLineMapper.fromDb).toList(),
                ),
              );
            },
            handleError: (error, stackTrace, sink) {
              sink.add(Either.left(error.toString()));
            },
          ),
        );
  }

  @override
  TaskEither<String, int> deleteLinesByEntry(int entryId) {
    return TaskEither.tryCatch(
      () => _local.deleteLinesByEntry(entryId),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> getTotalDebit(int entryId) {
    return TaskEither.tryCatch(
      () => _local.getTotalDebit(entryId),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> getTotalCredit(int entryId) {
    return TaskEither.tryCatch(
      () => _local.getTotalCredit(entryId),
      (error, stackTrace) => error.toString(),
    );
  }
}
