// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_settings_dao.dart';

// ignore_for_file: type=lint
mixin _$PosSettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  $PosSettingsTable get posSettings => attachedDatabase.posSettings;
  PosSettingsDaoManager get managers => PosSettingsDaoManager(this);
}

class PosSettingsDaoManager {
  final _$PosSettingsDaoMixin _db;
  PosSettingsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
  $$PosSettingsTableTableManager get posSettings =>
      $$PosSettingsTableTableManager(_db.attachedDatabase, _db.posSettings);
}
