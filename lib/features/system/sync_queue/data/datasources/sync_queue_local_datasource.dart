import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/system/sync_queue_dao.dart';
import '../mappers/sync_queue_mapper.dart';
import '../models/sync_queue_model.dart';
import 'sync_queue_local_datasource_impl.dart';

@LazySingleton(as: SyncQueueLocalDataSource)
class SyncQueueLocalDataSourceImpl implements SyncQueueLocalDataSource {
  final SyncQueueDao dao;

  SyncQueueLocalDataSourceImpl(this.dao);

  @override
  Future<int> enqueue({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? deviceUuid,
    int priority = 0,
    int maxAttempts = 5,
  }) {
    return dao.enqueue(
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
      deviceUuid: deviceUuid,
      priority: priority,
      maxAttempts: maxAttempts,
    );
  }

  @override
  Future<List<SyncQueueModel>> getAll({
    int limit = 100,
    int offset = 0,
  }) async {
    final result = await dao.getAll(
      limit: limit,
      offset: offset,
    );

    return result.map((e) => e.toModel(dao)).toList();
  }

  @override
  Stream<List<SyncQueueModel>> watchAll() {
    return dao.watchAll().map(
          (items) => items.map((e) => e.toModel(dao)).toList(),
        );
  }

  @override
  Future<SyncQueueModel?> getById(int id) async {
    final result = await dao.getById(id);
    return result?.toModel(dao);
  }

  @override
  Future<List<SyncQueueModel>> getPending({
    int limit = 100,
  }) async {
    final result = await dao.getPending(limit: limit);

    return result.map((e) => e.toModel(dao)).toList();
  }

  @override
  Stream<int> watchPendingCount() {
    return dao.watchPendingCount();
  }

  @override
  Future<SyncQueueModel?> claimNextPending() async {
    final result = await dao.claimNextPending();
    return result?.toModel(dao);
  }

  @override
  Future<bool> updateStatus({
    required int id,
    required String status,
    String? error,
  }) {
    return dao.updateStatus(
      id: id,
      status: status,
      error: error,
    );
  }

  @override
  Future<bool> markSynced(int id) {
    return dao.markSynced(id);
  }

  @override
  Future<bool> markFailed({
    required int id,
    required String error,
    Duration retryDelay = const Duration(minutes: 1),
  }) {
    return dao.markFailed(
      id: id,
      error: error,
      retryDelay: retryDelay,
    );
  }

  @override
  Future<bool> retry(int id) {
    return dao.retry(id);
  }

  @override
  Future<int> recoverProcessingItems({
    Duration timeout = const Duration(minutes: 5),
  }) {
    return dao.recoverProcessingItems(timeout: timeout);
  }

  @override
  Future<int> deleteItem(int id) {
    return dao.deleteItem(id);
  }

  @override
  Future<int> deleteSynced({DateTime? before}) {
    return dao.deleteSynced(before: before);
  }

  @override
  Future<int> getCountByStatus(String status) {
    return dao.getCountByStatus(status);
  }
}
