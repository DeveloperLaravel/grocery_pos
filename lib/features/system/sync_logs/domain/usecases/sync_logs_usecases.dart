import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sync_log.dart';
import '../repositories/sync_logs_repository.dart';

@lazySingleton
class InsertSyncLog {
  final SyncLogsRepository repository;
  InsertSyncLog(this.repository);

  TaskEither<Exception, int> call({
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
    return repository.insertLog(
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
    );
  }
}

@lazySingleton
class GetSyncLogs {
  final SyncLogsRepository repository;
  GetSyncLogs(this.repository);

  TaskEither<Exception, List<SyncLog>> call({
    int limit = 100,
    int offset = 0,
  }) =>
      repository.getAll(limit: limit, offset: offset);
}

@lazySingleton
class WatchSyncLogs {
  final SyncLogsRepository repository;
  WatchSyncLogs(this.repository);

  Stream<List<SyncLog>> call({int limit = 100}) =>
      repository.watchAll(limit: limit);
}

@lazySingleton
class GetSyncLogsByQueue {
  final SyncLogsRepository repository;
  GetSyncLogsByQueue(this.repository);

  TaskEither<Exception, List<SyncLog>> call(int queueId) =>
      repository.getByQueueId(queueId);
}

@lazySingleton
class GetSyncLogsByEntity {
  final SyncLogsRepository repository;
  GetSyncLogsByEntity(this.repository);

  TaskEither<Exception, List<SyncLog>> call({
    required String entityType,
    required String entityId,
  }) =>
      repository.getByEntity(
        entityType: entityType,
        entityId: entityId,
      );
}

@lazySingleton
class GetSuccessfulSyncLogs {
  final SyncLogsRepository repository;
  GetSuccessfulSyncLogs(this.repository);

  TaskEither<Exception, List<SyncLog>> call({
    int limit = 100,
  }) =>
      repository.getSuccessful(limit: limit);
}

@lazySingleton
class GetFailedSyncLogs {
  final SyncLogsRepository repository;
  GetFailedSyncLogs(this.repository);

  TaskEither<Exception, List<SyncLog>> call({
    int limit = 100,
  }) =>
      repository.getFailed(limit: limit);
}

@lazySingleton
class WatchFailedSyncLogs {
  final SyncLogsRepository repository;
  WatchFailedSyncLogs(this.repository);

  Stream<List<SyncLog>> call({int limit = 50}) =>
      repository.watchFailed(limit: limit);
}

@lazySingleton
class GetSyncLogCountByStatus {
  final SyncLogsRepository repository;
  GetSyncLogCountByStatus(this.repository);

  TaskEither<Exception, int> call(String status) =>
      repository.getCountByStatus(status);
}

@lazySingleton
class GetAverageSyncDuration {
  final SyncLogsRepository repository;
  GetAverageSyncDuration(this.repository);

  TaskEither<Exception, double?> call() => repository.getAverageDuration();
}

@lazySingleton
class DeleteOldSyncLogs {
  final SyncLogsRepository repository;
  DeleteOldSyncLogs(this.repository);

  TaskEither<Exception, int> call(DateTime date) =>
      repository.deleteOlderThan(date);
}

@lazySingleton
class DeleteSyncLog {
  final SyncLogsRepository repository;
  DeleteSyncLog(this.repository);

  TaskEither<Exception, int> call(int id) => repository.deleteLog(id);
}
