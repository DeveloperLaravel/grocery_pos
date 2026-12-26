// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_terminals_dao.dart';

// ignore_for_file: type=lint
mixin _$PosTerminalsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  PosTerminalsDaoManager get managers => PosTerminalsDaoManager(this);
}

class PosTerminalsDaoManager {
  final _$PosTerminalsDaoMixin _db;
  PosTerminalsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
}
