import 'package:drift/drift.dart';

@DataClassName('LocalLicenseDb')
class LocalLicenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get licenseKey => text().withLength(min: 1, max: 255)();
  TextColumn get payload => text()();
  TextColumn get signature => text()();
  TextColumn get status => text().withDefault(const Constant('unknown'))();
  DateTimeColumn get issuedAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime()();
  IntColumn get maxDevices => integer().withDefault(const Constant(1))();
  BoolColumn get isOffline => boolean().withDefault(const Constant(false))();
  TextColumn get deviceFingerprint => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
