import '../../../../core/database/app_database.dart';
import '../../domain/entities/license_entity.dart';

class LicenseModel extends LicenseEntity {
  const LicenseModel(
      {super.id,
      required super.licenseKey,
      required super.payload,
      required super.signature,
      required super.status,
      required super.issuedAt,
      required super.expiresAt,
      required super.maxDevices,
      required super.isOffline,
      super.deviceFingerprint});

  factory LicenseModel.fromDb(LocalLicenseDb row) => LicenseModel(
      id: row.id,
      licenseKey: row.licenseKey,
      payload: row.payload,
      signature: row.signature,
      status: row.status,
      issuedAt: row.issuedAt,
      expiresAt: row.expiresAt,
      maxDevices: row.maxDevices,
      isOffline: row.isOffline,
      deviceFingerprint: row.deviceFingerprint);
}
