
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/sync_log.dart';
import '../models/sync_log_model.dart';

extension SyncLogDbMapper on SyncLogDb {
  SyncLogModel toModel() {
    return SyncLogModel(
      id: id,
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
      createdAt: createdAt,
    );
  }
}

extension SyncLogModelMapper on SyncLogModel {
  SyncLog toEntity() {
    return SyncLog(
      id: id,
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
      createdAt: createdAt,
    );
  }
}
