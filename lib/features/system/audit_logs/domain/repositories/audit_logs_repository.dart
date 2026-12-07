
import 'package:fpdart/fpdart.dart';

import '../entities/audit_log.dart';

abstract interface class AuditLogsRepository {
  TaskEither<Exception, int> logAction({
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

  TaskEither<Exception, List<AuditLog>> getAll({
    int limit,
    int offset,
  });

  Stream<List<AuditLog>> watchAll({int limit});

  TaskEither<Exception, List<AuditLog>> getByAction(String action);

  TaskEither<Exception, List<AuditLog>> getByEntity({
    required String entityType,
    String? entityId,
    int limit,
  });

  TaskEither<Exception, List<AuditLog>> getByUser(
    String userId, {
    int limit,
  });

  TaskEither<Exception, List<AuditLog>> getByDevice(String deviceUuid);

  TaskEither<Exception, List<AuditLog>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int limit,
  });

  TaskEither<Exception, int> deleteOlderThan(DateTime date);

  TaskEither<Exception, int> getCount();
}