import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/audit_log.dart';
import '../repositories/audit_logs_repository.dart';

@lazySingleton
class CreateAuditLog {
  final AuditLogsRepository repository;
  CreateAuditLog(this.repository);

  TaskEither<Exception, int> call({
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
  }) =>
      repository.logAction(
        action: action,
        entityType: entityType,
        entityId: entityId,
        entityName: entityName,
        userId: userId,
        userName: userName,
        deviceUuid: deviceUuid,
        description: description,
        oldValues: oldValues,
        newValues: newValues,
        metadata: metadata,
        ipAddress: ipAddress,
      );
}

@lazySingleton
class GetAuditLogs {
  final AuditLogsRepository repository;
  GetAuditLogs(this.repository);

  TaskEither<Exception, List<AuditLog>> call({
    int limit = 100,
    int offset = 0,
  }) =>
      repository.getAll(limit: limit, offset: offset);
}

@lazySingleton
class WatchAuditLogs {
  final AuditLogsRepository repository;
  WatchAuditLogs(this.repository);

  Stream<List<AuditLog>> call({int limit = 100}) =>
      repository.watchAll(limit: limit);
}

@lazySingleton
class GetAuditLogsByAction {
  final AuditLogsRepository repository;
  GetAuditLogsByAction(this.repository);

  TaskEither<Exception, List<AuditLog>> call(String action) =>
      repository.getByAction(action);
}

@lazySingleton
class GetAuditLogsByEntity {
  final AuditLogsRepository repository;
  GetAuditLogsByEntity(this.repository);

  TaskEither<Exception, List<AuditLog>> call({
    required String entityType,
    String? entityId,
    int limit = 100,
  }) =>
      repository.getByEntity(
        entityType: entityType,
        entityId: entityId,
        limit: limit,
      );
}

@lazySingleton
class GetAuditLogsByUser {
  final AuditLogsRepository repository;
  GetAuditLogsByUser(this.repository);

  TaskEither<Exception, List<AuditLog>> call(
    String userId, {
    int limit = 100,
  }) =>
      repository.getByUser(userId, limit: limit);
}

@lazySingleton
class GetAuditLogsByDevice {
  final AuditLogsRepository repository;
  GetAuditLogsByDevice(this.repository);

  TaskEither<Exception, List<AuditLog>> call(String deviceUuid) =>
      repository.getByDevice(deviceUuid);
}

@lazySingleton
class GetAuditLogsByDateRange {
  final AuditLogsRepository repository;
  GetAuditLogsByDateRange(this.repository);

  TaskEither<Exception, List<AuditLog>> call({
    required DateTime from,
    required DateTime to,
    int limit = 1000,
  }) =>
      repository.getByDateRange(
        from: from,
        to: to,
        limit: limit,
      );
}

@lazySingleton
class DeleteOldAuditLogs {
  final AuditLogsRepository repository;
  DeleteOldAuditLogs(this.repository);

  TaskEither<Exception, int> call(DateTime date) =>
      repository.deleteOlderThan(date);
}

@lazySingleton
class GetAuditLogsCount {
  final AuditLogsRepository repository;
  GetAuditLogsCount(this.repository);

  TaskEither<Exception, int> call() => repository.getCount();
}
