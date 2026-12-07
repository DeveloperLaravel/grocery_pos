
import '../models/audit_log_model.dart';

abstract interface class AuditLogsLocalDataSource {
  Future<int> logAction({
    required String action,
    required String entityType,
    String? entityId,
    String? entityName,
    String? userId,
    String? userName,
    String? deviceUuid,
    String? description,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
    Map<String, dynamic>? metadata,
    String? ipAddress,
  });

  Future<List<AuditLogModel>> getAll({
    int limit,
    int offset,
  });

  Stream<List<AuditLogModel>> watchAll({int limit});

  Future<List<AuditLogModel>> getByAction(String action);

  Future<List<AuditLogModel>> getByEntity({
    required String entityType,
    String? entityId,
    int limit,
  });

  Future<List<AuditLogModel>> getByUser(
    String userId, {
    int limit,
  });

  Future<List<AuditLogModel>> getByDevice(String deviceUuid);

  Future<List<AuditLogModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int limit,
  });

  Future<int> deleteOlderThan(DateTime date);

  Future<int> getCount();
}