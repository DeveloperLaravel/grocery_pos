import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

typedef ActivatedDeviceRow = ActivatedDeviceDb;

@lazySingleton
class ActivatedDevicesDao {
  final AppDatabase db;

  ActivatedDevicesDao(this.db);

  Future<List<ActivatedDeviceRow>> getForLicense(int id) {
    return (db.select(db.activatedDevices)
          ..where((table) => table.licenseId.equals(id)))
        .get();
  }

  Future<ActivatedDeviceRow?> find(
    int id,
    String fingerprint,
  ) {
    return (db.select(db.activatedDevices)
          ..where(
            (table) =>
                table.licenseId.equals(id) &
                table.fingerprint.equals(fingerprint),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> save({
    required int licenseId,
    required String fingerprint,
    String? deviceName,
  }) {
    return db.into(db.activatedDevices).insert(
          ActivatedDevicesCompanion.insert(
            licenseId: licenseId,
            fingerprint: fingerprint,
            deviceName: Value(deviceName),
            activatedAt: Value(DateTime.now().toUtc()),
          ),
        );
  }

  Future<bool> deactivate(int id) async {
    final affectedRows =
        await (db.update(db.activatedDevices)
              ..where((table) => table.id.equals(id)))
            .write(
      const ActivatedDevicesCompanion(
        isActive: Value(false),
      ),
    );

    return affectedRows > 0;
  }
}