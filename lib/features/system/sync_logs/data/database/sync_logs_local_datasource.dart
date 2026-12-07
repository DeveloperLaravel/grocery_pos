


import '../models/sync_log_model.dart';

abstract interface class SyncLogsLocalDataSource {
  Future<int> insertLog({
    int? queueId,
    String? entityType,
    String? entityId,
    String? operation,
    String status,
    int? durationMs,
    int? httpStatusCode,
    String? message,
    String? errorDetails,
    String? responseData,
    String? deviceUuid,
  });

  Future<List<SyncLogModel>> getAll({
    int limit,
    int offset,
  });

  Stream<List<SyncLogModel>> watchAll({int limit});

  Future<List<SyncLogModel>> getByQueueId(int queueId);

  Future<List<SyncLogModel>> getByEntity({
    required String entityType,
    required String entityId,
  });

  Future<List<SyncLogModel>> getSuccessful({int limit});

  Future<List<SyncLogModel>> getFailed({int limit});

  Stream<List<SyncLogModel>> watchFailed({int limit});

  Future<int> getCountByStatus(String status);

  Future<double?> getAverageDuration();

  Future<int> deleteOlderThan(DateTime date);

  Future<int> deleteLog(int id);
}
