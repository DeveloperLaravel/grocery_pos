
import 'package:fpdart/fpdart.dart';

import '../entities/sync_log.dart';

abstract interface class SyncLogsRepository {
  TaskEither<Exception, int> insertLog({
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

  TaskEither<Exception, List<SyncLog>> getAll({
    int limit,
    int offset,
  });

  Stream<List<SyncLog>> watchAll({int limit});

  TaskEither<Exception, List<SyncLog>> getByQueueId(int queueId);

  TaskEither<Exception, List<SyncLog>> getByEntity({
    required String entityType,
    required String entityId,
  });

  TaskEither<Exception, List<SyncLog>> getSuccessful({int limit});

  TaskEither<Exception, List<SyncLog>> getFailed({int limit});

  Stream<List<SyncLog>> watchFailed({int limit});

  TaskEither<Exception, int> getCountByStatus(String status);

  TaskEither<Exception, double?> getAverageDuration();

  TaskEither<Exception, int> deleteOlderThan(DateTime date);

  TaskEither<Exception, int> deleteLog(int id);
}