import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/sync_log.dart';
import '../../domain/repositories/sync_logs_repository.dart';
import '../datasources/sync_logs_local_datasource.dart';
import '../mappers/sync_logs_mapper.dart';

@LazySingleton(as: SyncLogsRepository)
class SyncLogsRepositoryImpl implements SyncLogsRepository {
  final SyncLogsLocalDataSource local;

  SyncLogsRepositoryImpl(this.local);

  @override
  TaskEither<Exception, int> insertLog({
    int? queueId,
    String? entityType,
    String? entityId,
    String? operation,
    String status = 'failed',
    int? durationMs,
    int? httpStatusCode,
    String? message,
    String? errorDetails,
    String? responseData,
    String? deviceUuid,
  }) {
    return TaskEither.tryCatch(
      () => local.insertLog(
        queueId: queueId,
        entityType: entityType,
        entityId: entityId,
        operation: operation,
        status: status,
        durationMs: durationMs,
        httpStatusCode: httpStatusCode,
        message: message,
        errorDetails: errorDetails,
        responseData: responseData,
        deviceUuid: deviceUuid,
      ),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, List<SyncLog>> getAll({
    int limit = 100,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () => local.getAll(limit: limit, offset: offset),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<SyncLog>> watchAll({int limit = 100}) {
    return local.watchAll(limit: limit).map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, List<SyncLog>> getByQueueId(int queueId) {
    return TaskEither.tryCatch(
      () => local.getByQueueId(queueId),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<SyncLog>> getByEntity({
    required String entityType,
    required String entityId,
  }) {
    return TaskEither.tryCatch(
      () => local.getByEntity(
        entityType: entityType,
        entityId: entityId,
      ),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<SyncLog>> getSuccessful({
    int limit = 100,
  }) {
    return TaskEither.tryCatch(
      () => local.getSuccessful(limit: limit),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<SyncLog>> getFailed({
    int limit = 100,
  }) {
    return TaskEither.tryCatch(
      () => local.getFailed(limit: limit),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<SyncLog>> watchFailed({int limit = 50}) {
    return local.watchFailed(limit: limit).map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, int> getCountByStatus(String status) {
    return TaskEither.tryCatch(
      () => local.getCountByStatus(status),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, double?> getAverageDuration() {
    return TaskEither.tryCatch(
      local.getAverageDuration,
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteOlderThan(DateTime date) {
    return TaskEither.tryCatch(
      () => local.deleteOlderThan(date),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteLog(int id) {
    return TaskEither.tryCatch(
      () => local.deleteLog(id),
      (e, s) => Exception(e.toString()),
    );
  }
}
