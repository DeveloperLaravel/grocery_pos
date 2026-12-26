// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_licenses_dao.dart';

// ignore_for_file: type=lint
mixin _$LocalLicensesDaoMixin on DatabaseAccessor<AppDatabase> {
  $LocalLicensesTable get localLicenses => attachedDatabase.localLicenses;
  LocalLicensesDaoManager get managers => LocalLicensesDaoManager(this);
}

class LocalLicensesDaoManager {
  final _$LocalLicensesDaoMixin _db;
  LocalLicensesDaoManager(this._db);
  $$LocalLicensesTableTableManager get localLicenses =>
      $$LocalLicensesTableTableManager(_db.attachedDatabase, _db.localLicenses);
}
