import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/system/sync_logs_dao.dart';
import '../mappers/sync_logs_mapper.dart';
import '../models/sync_log_model.dart';
import 'sync_logs_local_datasource.dart';

@LazySingleton(as: SyncLogsLocalDataSource)
class SyncLogsLocalDataSourceImpl implements SyncLogsLocalDataSource {
  final SyncLogsDao dao;

  SyncLogsLocalDataSourceImpl(this.dao);

  @override
  Future<int> insertLog({
    int? queueId,
    String? entityType,
    String? entityId,
    String? operation,
    String status = 'failed',
    int? durationMs,
    int? httpStatusCode,
    String? message,
    String? errorDetails,
    String? responseData,
    String? deviceUuid,
  }) {
    return dao.insertLog(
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
    );
  }

  @override
  Future<List<SyncLogModel>> getAll({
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
  Stream<List<SyncLogModel>> watchAll({
    int limit = 100,
  }) {
    return dao.watchAll(limit: limit).map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<List<SyncLogModel>> getByQueueId(int queueId) async {
    final items = await dao.getByQueueId(queueId);
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SyncLogModel>> getByEntity({
    required String entityType,
    required String entityId,
  }) async {
    final items = await dao.getByEntity(
      entityType: entityType,
      entityId: entityId,
    );
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SyncLogModel>> getSuccessful({
    int limit = 100,
  }) async {
    final items = await dao.getSuccessful(limit: limit);
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SyncLogModel>> getFailed({
    int limit = 100,
  }) async {
    final items = await dao.getFailed(limit: limit);
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<SyncLogModel>> watchFailed({
    int limit = 50,
  }) {
    return dao.watchFailed(limit: limit).map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<int> getCountByStatus(String status) {
    return dao.getCountByStatus(status);
  }

  @override
  Future<double?> getAverageDuration() {
    return dao.getAverageDuration();
  }

  @override
  Future<int> deleteOlderThan(DateTime date) {
    return dao.deleteOlderThan(date);
  }

  @override
  Future<int> deleteLog(int id) {
    return dao.deleteLog(id);
  }
}
