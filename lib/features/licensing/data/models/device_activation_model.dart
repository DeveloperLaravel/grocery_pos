import '../../../../core/database/app_database.dart';
import '../../domain/entities/license_device_entity.dart';

class DeviceActivationModel extends LicenseDeviceEntity {
  const DeviceActivationModel(
      {required super.id,
      required super.licenseId,
      required super.fingerprint,
      super.deviceName,
      required super.activatedAt,
      super.lastValidatedAt,
      required super.isActive});

  factory DeviceActivationModel.fromDb(ActivatedDeviceDb row) =>
      DeviceActivationModel(
          id: row.id,
          licenseId: row.licenseId,
          fingerprint: row.fingerprint,
          deviceName: row.deviceName,
          activatedAt: row.activatedAt,
          lastValidatedAt: row.lastValidatedAt,
          isActive: row.isActive);
}
