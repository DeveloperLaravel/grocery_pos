import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

typedef LocalLicenseRow = LocalLicenseDb;

@lazySingleton
class LocalLicensesDao {
  final AppDatabase db;

  LocalLicensesDao(this.db);

  Future<LocalLicenseRow?> getCurrent() {
    return (db.select(db.localLicenses)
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
    return db.into(db.localLicenses).insert(
          LocalLicensesCompanion.insert(
            licenseKey: licenseKey,
            payload: payload,
            signature: signature,
            status: Value(status),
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
        await (db.update(db.localLicenses)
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