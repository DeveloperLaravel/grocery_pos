import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/system/audit_logs_dao.dart';
import '../mappers/audit_log_mapper.dart';
import '../models/audit_log_model.dart';
import 'audit_logs_local_datasource.dart';

@LazySingleton(as: AuditLogsLocalDataSource)
class AuditLogsLocalDataSourceImpl implements AuditLogsLocalDataSource {
  final AuditLogsDao dao;

  AuditLogsLocalDataSourceImpl(this.dao);

  @override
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
  }) {
    return dao.logAction(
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

  @override
  Future<List<AuditLogModel>> getAll({
    int limit = 100,
    int offset = 0,
  }) async {
    final items = await dao.getAll(
      limit: limit,
      offset: offset,
    );
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<AuditLogModel>> watchAll({
    int limit = 100,
  }) {
    return dao.watchAll(limit: limit).map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<List<AuditLogModel>> getByAction(String action) async {
    final items = await dao.getByAction(action);
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<AuditLogModel>> getByEntity({
    required String entityType,
    String? entityId,
    int limit = 100,
  }) async {
    final items = await dao.getByEntity(
      entityType: entityType,
      entityId: entityId,
      limit: limit,
    );
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<AuditLogModel>> getByUser(
    String userId, {
    int limit = 100,
  }) async {
    final items = await dao.getByUser(
      userId,
      limit: limit,
    );
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<AuditLogModel>> getByDevice(String deviceUuid) async {
    final items = await dao.getByDevice(deviceUuid);
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<AuditLogModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int limit = 1000,
  }) async {
    final items = await dao.getByDateRange(
      from: from,
      to: to,
      limit: limit,
    );
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<int> deleteOlderThan(DateTime date) {
    return dao.deleteOlderThan(date);
  }

  @override
  Future<int> getCount() => dao.getCount();
}
