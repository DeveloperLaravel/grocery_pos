import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/sync_queue.dart';
import '../../domain/repositories/sync_queue_repository.dart';
import '../datasources/sync_queue_local_datasource_impl.dart';
import '../mappers/sync_queue_mapper.dart';

@LazySingleton(as: SyncQueueRepository)
class SyncQueueRepositoryImpl implements SyncQueueRepository {
  final SyncQueueLocalDataSource local;

  SyncQueueRepositoryImpl(this.local);

  @override
  TaskEither<Exception, int> enqueue({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? deviceUuid,
    int priority = 0,
    int maxAttempts = 5,
  }) {
    return TaskEither.tryCatch(
      () => local.enqueue(
        entityType: entityType,
        entityId: entityId,
        operation: operation,
        payload: payload,
        deviceUuid: deviceUuid,
        priority: priority,
        maxAttempts: maxAttempts,
      ),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, List<SyncQueue>> getAll({
    int limit = 100,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () => local.getAll(limit: limit, offset: offset),
      (error, stackTrace) => Exception(error.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<SyncQueue>> watchAll() {
    return local.watchAll().map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, SyncQueue?> getById(int id) {
    return TaskEither.tryCatch(
      () => local.getById(id),
      (error, stackTrace) => Exception(error.toString()),
    ).map((item) => item?.toEntity());
  }

  @override
  TaskEither<Exception, List<SyncQueue>> getPending({
    int limit = 100,
  }) {
    return TaskEither.tryCatch(
      () => local.getPending(limit: limit),
      (error, stackTrace) => Exception(error.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<int> watchPendingCount() => local.watchPendingCount();

  @override
  TaskEither<Exception, SyncQueue?> claimNextPending() {
    return TaskEither.tryCatch(
      local.claimNextPending,
      (error, stackTrace) => Exception(error.toString()),
    ).map((item) => item?.toEntity());
  }

  @override
  TaskEither<Exception, bool> updateStatus({
    required int id,
    required String status,
    String? error,
  }) {
    return TaskEither.tryCatch(
      () => local.updateStatus(
        id: id,
        status: status,
        error: error,
      ),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> markSynced(int id) {
    return TaskEither.tryCatch(
      () => local.markSynced(id),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> markFailed({
    required int id,
    required String error,
    Duration retryDelay = const Duration(minutes: 1),
  }) {
    return TaskEither.tryCatch(
      () => local.markFailed(
        id: id,
        error: error,
        retryDelay: retryDelay,
      ),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> retry(int id) {
    return TaskEither.tryCatch(
      () => local.retry(id),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, int> recoverProcessingItems({
    Duration timeout = const Duration(minutes: 5),
  }) {
    return TaskEither.tryCatch(
      () => local.recoverProcessingItems(timeout: timeout),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteItem(int id) {
    return TaskEither.tryCatch(
      () => local.deleteItem(id),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteSynced({
    DateTime? before,
  }) {
    return TaskEither.tryCatch(
      () => local.deleteSynced(before: before),
      (error, stackTrace) => Exception(error.toString()),
    );
  }

  @override
  TaskEither<Exception, int> getCountByStatus(String status) {
    return TaskEither.tryCatch(
      () => local.getCountByStatus(status),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}
