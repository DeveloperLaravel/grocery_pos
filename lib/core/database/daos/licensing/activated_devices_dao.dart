import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

import '../../tables/licensing/activated_devices_table.dart';

part 'activated_devices_dao.g.dart';

typedef ActivatedDeviceRow = ActivatedDeviceDb;

@DriftAccessor(tables: [ActivatedDevices])
@lazySingleton
class ActivatedDevicesDao extends DatabaseAccessor<AppDatabase>
    with _$ActivatedDevicesDaoMixin {
  ActivatedDevicesDao(super.db);

  Future<List<ActivatedDeviceRow>> getForLicense(int id) {
    return (attachedDatabase.select(attachedDatabase.activatedDevices)
          ..where((table) => table.licenseId.equals(id)))
        .get();
  }

  Future<ActivatedDeviceRow?> find(
    int id,
    String fingerprint,
  ) {
    return (attachedDatabase.select(attachedDatabase.activatedDevices)
          ..where(
            (table) =>
                table.licenseId.equals(id) &
                table.fingerprint.equals(fingerprint),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> save({
    required int licenseId,
    required String fingerprint,
    String? deviceName,
  }) {
    return attachedDatabase.into(attachedDatabase.activatedDevices).insert(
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
        await (attachedDatabase.update(attachedDatabase.activatedDevices)
              ..where((table) => table.id.equals(id)))
            .write(
      const ActivatedDevicesCompanion(
        isActive: Value(false),
      ),
    );

    return affectedRows > 0;
  }
}
