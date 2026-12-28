import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/audit_log.dart';
import '../../domain/repositories/audit_logs_repository.dart';
import '../datasources/audit_logs_local_datasource.dart';
import '../mappers/audit_log_mapper.dart';

@LazySingleton(as: AuditLogsRepository)
class AuditLogsRepositoryImpl implements AuditLogsRepository {
  final AuditLogsLocalDataSource local;

  AuditLogsRepositoryImpl(this.local);

  @override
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
  }) {
    return TaskEither.tryCatch(
      () => local.logAction(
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
      ),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, List<AuditLog>> getAll({
    int limit = 100,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () => local.getAll(limit: limit, offset: offset),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<AuditLog>> watchAll({int limit = 100}) {
    return local.watchAll(limit: limit).map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, List<AuditLog>> getByAction(String action) {
    return TaskEither.tryCatch(
      () => local.getByAction(action),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<AuditLog>> getByEntity({
    required String entityType,
    String? entityId,
    int limit = 100,
  }) {
    return TaskEither.tryCatch(
      () => local.getByEntity(
        entityType: entityType,
        entityId: entityId,
        limit: limit,
      ),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<AuditLog>> getByUser(
    String userId, {
    int limit = 100,
  }) {
    return TaskEither.tryCatch(
      () => local.getByUser(userId, limit: limit),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<AuditLog>> getByDevice(String deviceUuid) {
    return TaskEither.tryCatch(
      () => local.getByDevice(deviceUuid),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<AuditLog>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int limit = 1000,
  }) {
    return TaskEither.tryCatch(
      () => local.getByDateRange(
        from: from,
        to: to,
        limit: limit,
      ),
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, int> deleteOlderThan(DateTime date) {
    return TaskEither.tryCatch(
      () => local.deleteOlderThan(date),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> getCount() {
    return TaskEither.tryCatch(
      local.getCount,
      (e, s) => Exception(e.toString()),
    );
  }
}
