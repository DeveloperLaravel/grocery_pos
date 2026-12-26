// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_logs_dao.dart';

// ignore_for_file: type=lint
mixin _$SyncLogsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SyncQueueTable get syncQueue => attachedDatabase.syncQueue;
  $SyncLogsTable get syncLogs => attachedDatabase.syncLogs;
  SyncLogsDaoManager get managers => SyncLogsDaoManager(this);
}

class SyncLogsDaoManager {
  final _$SyncLogsDaoMixin _db;
  SyncLogsDaoManager(this._db);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db.attachedDatabase, _db.syncQueue);
  $$SyncLogsTableTableManager get syncLogs =>
      $$SyncLogsTableTableManager(_db.attachedDatabase, _db.syncLogs);
}
