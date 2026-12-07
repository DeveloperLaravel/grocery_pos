
import '../models/sync_queue_model.dart';

abstract interface class SyncQueueLocalDataSource {
  Future<int> enqueue({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? deviceUuid,
    int priority,
    int maxAttempts,
  });

  Future<List<SyncQueueModel>> getAll({
    int limit,
    int offset,
  });

  Stream<List<SyncQueueModel>> watchAll();

  Future<SyncQueueModel?> getById(int id);

  Future<List<SyncQueueModel>> getPending({int limit});

  Stream<int> watchPendingCount();

  Future<SyncQueueModel?> claimNextPending();

  Future<bool> updateStatus({
    required int id,
    required String status,
    String? error,
  });

  Future<bool> markSynced(int id);

  Future<bool> markFailed({
    required int id,
    required String error,
    Duration retryDelay,
  });

  Future<bool> retry(int id);

  Future<int> recoverProcessingItems({Duration timeout});

  Future<int> deleteItem(int id);

  Future<int> deleteSynced({DateTime? before});

  Future<int> getCountByStatus(String status);
}
