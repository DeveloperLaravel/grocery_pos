
import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/system/sync_queue_dao.dart';
import '../../domain/entities/sync_queue.dart';
import '../models/sync_queue_model.dart';

extension SyncQueueDbMapper on SyncQueueDb {
  SyncQueueModel toModel(
    SyncQueueDao dao,
  ) {
    return SyncQueueModel(
      id: id,
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: dao.decodePayload(this),
      status: status,
      deviceUuid: deviceUuid,
      priority: priority,
      attempts: attempts,
      maxAttempts: maxAttempts,
      lastError: lastError,
      nextRetryAt: nextRetryAt,
      syncedAt: syncedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension SyncQueueModelMapper on SyncQueueModel {
  SyncQueue toEntity() {
    return SyncQueue(
      id: id,
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
      status: status,
      deviceUuid: deviceUuid,
      priority: priority,
      attempts: attempts,
      maxAttempts: maxAttempts,
      lastError: lastError,
      nextRetryAt: nextRetryAt,
      syncedAt: syncedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
