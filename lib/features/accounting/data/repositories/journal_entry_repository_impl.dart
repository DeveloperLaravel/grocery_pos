import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/journal_entry.dart';
import '../../domain/repositories/journal_entry_repository.dart';
import '../datasources/journal_entry_local_datasource.dart';
import '../mappers/journal_entry_mapper.dart';

@LazySingleton(as: JournalEntryRepository)
class JournalEntryRepositoryImpl implements JournalEntryRepository {
  final JournalEntryLocalDataSource _local;

  JournalEntryRepositoryImpl(this._local);

  @override
  TaskEither<String, int> insertEntry(JournalEntry entry) {
    return TaskEither.tryCatch(
      () => _local.insertEntry(JournalEntryMapper.toModel(entry)),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, bool> updateEntry(int id, JournalEntry entry) {
    return TaskEither.tryCatch(
      () => _local.updateEntry(id, JournalEntryMapper.toModel(entry)),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> deleteDraft(int id) {
    return TaskEither.tryCatch(
      () => _local.deleteDraft(id),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<JournalEntry>> getAllEntries() {
    return TaskEither.tryCatch(() async {
      final result = await _local.getAllEntries();
      return result.map(JournalEntryMapper.toEntity).toList();
    }, (error, stackTrace) => error.toString());
  }

  @override
  Stream<Either<String, List<JournalEntry>>> watchAllEntries() {
    return _local.watchAllEntries().transform(
      StreamTransformer.fromHandlers(
        handleData: (data, sink) {
          sink.add(
            Either.right(data.map(JournalEntryMapper.toEntity).toList()),
          );
        },
        handleError: (error, stackTrace, sink) {
          sink.add(Either.left(error.toString()));
        },
      ),
    );
  }

  @override
  TaskEither<String, JournalEntry?> getEntryById(int id) {
    return TaskEither.tryCatch(() async {
      final result = await _local.getEntryById(id);
      return result == null ? null : JournalEntryMapper.toEntity(result);
    }, (error, stackTrace) => error.toString());
  }

  @override
  TaskEither<String, JournalEntry?> getEntryByNumber(String number) {
    return TaskEither.tryCatch(() async {
      final result = await _local.getEntryByNumber(number);
      return result == null ? null : JournalEntryMapper.toEntity(result);
    }, (error, stackTrace) => error.toString());
  }

  @override
  TaskEither<String, List<JournalEntry>> getEntriesByStatus(String status) {
    return TaskEither.tryCatch(() async {
      final result = await _local.getEntriesByStatus(status);
      return result.map(JournalEntryMapper.toEntity).toList();
    }, (error, stackTrace) => error.toString());
  }

  @override
  TaskEither<String, List<JournalEntry>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  ) {
    return TaskEither.tryCatch(() async {
      final result = await _local.getEntriesByDateRange(from, to);
      return result.map(JournalEntryMapper.toEntity).toList();
    }, (error, stackTrace) => error.toString());
  }

  @override
  TaskEither<String, int> changePosting(
    int id, {
    required bool reverse,
    required String reason,
  }) => TaskEither.tryCatch(
    () => _local.changePosting(id, reverse: reverse, reason: reason),
    (_, _) => 'تعذرت العملية. راجع حالة القيد والحسابات وتوازن الطرفين.',
  );
}
