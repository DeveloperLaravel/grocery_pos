import 'package:drift/drift.dart';

import 'local_licenses_table.dart';

@DataClassName('ActivatedDeviceDb')
class ActivatedDevices extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get licenseId =>
      integer().references(LocalLicenses, #id)();

  TextColumn get fingerprint =>
      text().withLength(min: 1, max: 255)();

  TextColumn get deviceName => text().nullable()();

  DateTimeColumn get activatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get lastValidatedAt =>
      dateTime().nullable()();

  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {licenseId, fingerprint},
      ];
}