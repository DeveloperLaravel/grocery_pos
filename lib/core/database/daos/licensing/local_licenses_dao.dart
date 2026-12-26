import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

import '../../tables/licensing/local_licenses_table.dart';

part 'local_licenses_dao.g.dart';

typedef LocalLicenseRow = LocalLicenseDb;

@DriftAccessor(tables: [LocalLicenses])
@lazySingleton
class LocalLicensesDao extends DatabaseAccessor<AppDatabase>
    with _$LocalLicensesDaoMixin {
  LocalLicensesDao(super.db);

  Future<LocalLicenseRow?> getCurrent() {
    return (attachedDatabase.select(attachedDatabase.localLicenses)
          ..orderBy([
            (table) => OrderingTerm.desc(table.updatedAt),
            (table) => OrderingTerm.desc(table.id),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> save({
    required String licenseKey,
    required String payload,
    required String signature,
    required String status,
    required DateTime issuedAt,
    required DateTime expiresAt,
    required int maxDevices,
    required bool isOffline,
    String? deviceFingerprint,
  }) {
    return attachedDatabase.into(attachedDatabase.localLicenses).insert(
          LocalLicensesCompanion.insert(
            licenseKey: licenseKey,
            payload: payload,
            signature: signature,
            status: Value(status),
            createdAt: Value(DateTime.now().toUtc()),
            updatedAt: Value(DateTime.now().toUtc()),
            issuedAt: issuedAt.toUtc(),
            expiresAt: expiresAt.toUtc(),
            maxDevices: Value(maxDevices),
            isOffline: Value(isOffline),
            deviceFingerprint: Value(deviceFingerprint),
          ),
        );
  }

  Future<bool> updateLicense(
    int id,
    String status,
  ) async {
    final affectedRows =
        await (attachedDatabase.update(attachedDatabase.localLicenses)
              ..where((table) => table.id.equals(id)))
            .write(
      LocalLicensesCompanion(
        status: Value(status),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );

    return affectedRows > 0;
  }
}
