
import 'package:fpdart/fpdart.dart';

import '../entities/sync_queue.dart';

abstract interface class SyncQueueRepository {
  TaskEither<Exception, int> enqueue({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? deviceUuid,
    int priority,
    int maxAttempts,
  });

  TaskEither<Exception, List<SyncQueue>> getAll({
    int limit,
    int offset,
  });

  Stream<List<SyncQueue>> watchAll();

  TaskEither<Exception, SyncQueue?> getById(int id);

  TaskEither<Exception, List<SyncQueue>> getPending({
    int limit,
  });

  Stream<int> watchPendingCount();

  TaskEither<Exception, SyncQueue?> claimNextPending();

  TaskEither<Exception, bool> updateStatus({
    required int id,
    required String status,
    String? error,
  });

  TaskEither<Exception, bool> markSynced(int id);

  TaskEither<Exception, bool> markFailed({
    required int id,
    required String error,
    Duration retryDelay,
  });

  TaskEither<Exception, bool> retry(int id);

  TaskEither<Exception, int> recoverProcessingItems({
    Duration timeout,
  });

  TaskEither<Exception, int> deleteItem(int id);

  TaskEither<Exception, int> deleteSynced({
    DateTime? before,
  });

  TaskEither<Exception, int> getCountByStatus(String status);
}
