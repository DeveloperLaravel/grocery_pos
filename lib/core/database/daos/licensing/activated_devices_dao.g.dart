// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activated_devices_dao.dart';

// ignore_for_file: type=lint
mixin _$ActivatedDevicesDaoMixin on DatabaseAccessor<AppDatabase> {
  $LocalLicensesTable get localLicenses => attachedDatabase.localLicenses;
  $ActivatedDevicesTable get activatedDevices =>
      attachedDatabase.activatedDevices;
  ActivatedDevicesDaoManager get managers => ActivatedDevicesDaoManager(this);
}

class ActivatedDevicesDaoManager {
  final _$ActivatedDevicesDaoMixin _db;
  ActivatedDevicesDaoManager(this._db);
  $$LocalLicensesTableTableManager get localLicenses =>
      $$LocalLicensesTableTableManager(_db.attachedDatabase, _db.localLicenses);
  $$ActivatedDevicesTableTableManager get activatedDevices =>
      $$ActivatedDevicesTableTableManager(
        _db.attachedDatabase,
        _db.activatedDevices,
      );
}
