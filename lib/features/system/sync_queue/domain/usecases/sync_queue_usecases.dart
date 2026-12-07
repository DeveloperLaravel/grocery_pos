
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sync_queue.dart';
import '../repositories/sync_queue_repository.dart';

// =====================================================
// Enqueue
// =====================================================

@lazySingleton
class EnqueueSyncOperation {
  final SyncQueueRepository repository;

  EnqueueSyncOperation(this.repository);

  TaskEither<Exception, int> call({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? deviceUuid,
    int priority = 0,
    int maxAttempts = 5,
  }) {
    return repository.enqueue(
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
      deviceUuid: deviceUuid,
      priority: priority,
      maxAttempts: maxAttempts,
    );
  }
}

// =====================================================
// Get All
// =====================================================

@lazySingleton
class GetSyncQueue {
  final SyncQueueRepository repository;

  GetSyncQueue(this.repository);

  TaskEither<Exception, List<SyncQueue>> call({
    int limit = 100,
    int offset = 0,
  }) {
    return repository.getAll(limit: limit, offset: offset);
  }
}

// =====================================================
// Watch All
// =====================================================

@lazySingleton
class WatchSyncQueue {
  final SyncQueueRepository repository;

  WatchSyncQueue(this.repository);

  Stream<List<SyncQueue>> call() => repository.watchAll();
}

// =====================================================
// Get By ID
// =====================================================

@lazySingleton
class GetSyncQueueById {
  final SyncQueueRepository repository;

  GetSyncQueueById(this.repository);

  TaskEither<Exception, SyncQueue?> call(int id) {
    return repository.getById(id);
  }
}

// =====================================================
// Get Pending
// =====================================================

@lazySingleton
class GetPendingSyncOperations {
  final SyncQueueRepository repository;

  GetPendingSyncOperations(this.repository);

  TaskEither<Exception, List<SyncQueue>> call({
    int limit = 100,
  }) {
    return repository.getPending(limit: limit);
  }
}

// =====================================================
// Watch Pending Count
// =====================================================

@lazySingleton
class WatchPendingSyncCount {
  final SyncQueueRepository repository;

  WatchPendingSyncCount(this.repository);

  Stream<int> call() => repository.watchPendingCount();
}

// =====================================================
// Claim Next
// =====================================================

@lazySingleton
class ClaimNextSyncOperation {
  final SyncQueueRepository repository;

  ClaimNextSyncOperation(this.repository);

  TaskEither<Exception, SyncQueue?> call() {
    return repository.claimNextPending();
  }
}

// =====================================================
// Update Status
// =====================================================

@lazySingleton
class UpdateSyncOperationStatus {
  final SyncQueueRepository repository;

  UpdateSyncOperationStatus(this.repository);

  TaskEither<Exception, bool> call({
    required int id,
    required String status,
    String? error,
  }) {
    return repository.updateStatus(
      id: id,
      status: status,
      error: error,
    );
  }
}

// =====================================================
// Mark Synced
// =====================================================

@lazySingleton
class MarkSyncOperationSynced {
  final SyncQueueRepository repository;

  MarkSyncOperationSynced(this.repository);

  TaskEither<Exception, bool> call(int id) {
    return repository.markSynced(id);
  }
}

// =====================================================
// Mark Failed
// =====================================================

@lazySingleton
class MarkSyncOperationFailed {
  final SyncQueueRepository repository;

  MarkSyncOperationFailed(this.repository);

  TaskEither<Exception, bool> call({
    required int id,
    required String error,
    Duration retryDelay = const Duration(minutes: 1),
  }) {
    return repository.markFailed(
      id: id,
      error: error,
      retryDelay: retryDelay,
    );
  }
}

// =====================================================
// Retry
// =====================================================

@lazySingleton
class RetrySyncOperation {
  final SyncQueueRepository repository;

  RetrySyncOperation(this.repository);

  TaskEither<Exception, bool> call(int id) {
    return repository.retry(id);
  }
}

// =====================================================
// Recover Processing
// =====================================================

@lazySingleton
class RecoverProcessingSyncOperations {
  final SyncQueueRepository repository;

  RecoverProcessingSyncOperations(this.repository);

  TaskEither<Exception, int> call({
    Duration timeout = const Duration(minutes: 5),
  }) {
    return repository.recoverProcessingItems(timeout: timeout);
  }
}

// =====================================================
// Delete
// =====================================================

@lazySingleton
class DeleteSyncOperation {
  final SyncQueueRepository repository;

  DeleteSyncOperation(this.repository);

  TaskEither<Exception, int> call(int id) {
    return repository.deleteItem(id);
  }
}

// =====================================================
// Delete Synced
// =====================================================

@lazySingleton
class DeleteSyncedOperations {
  final SyncQueueRepository repository;

  DeleteSyncedOperations(this.repository);

  TaskEither<Exception, int> call({
    DateTime? before,
  }) {
    return repository.deleteSynced(before: before);
  }
}

// =====================================================
// Count By Status
// =====================================================

@lazySingleton
class GetSyncQueueCountByStatus {
  final SyncQueueRepository repository;

  GetSyncQueueCountByStatus(this.repository);

  TaskEither<Exception, int> call(String status) {
    return repository.getCountByStatus(status);
  }
}
