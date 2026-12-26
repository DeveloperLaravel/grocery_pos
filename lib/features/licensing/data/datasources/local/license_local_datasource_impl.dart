import 'package:injectable/injectable.dart';
import '../../../../../core/database/daos/licensing/activated_devices_dao.dart';
import '../../../../../core/database/daos/licensing/local_licenses_dao.dart';
import '../../models/device_activation_model.dart';
import '../../models/license_model.dart';
import 'license_local_datasource.dart';

@LazySingleton(as: LicenseLocalDataSource)
class LicenseLocalDataSourceImpl implements LicenseLocalDataSource {
  final LocalLicensesDao licenses;
  final ActivatedDevicesDao devices;
  LicenseLocalDataSourceImpl(this.licenses, this.devices);
  @override
  Future<LicenseModel?> getCurrent() async {
    final row = await licenses.getCurrent();
    return row == null ? null : LicenseModel.fromDb(row);
  }

  @override
  Future<int> save(LicenseModel license) => licenses.save(
      licenseKey: license.licenseKey,
      payload: license.payload,
      signature: license.signature,
      status: license.status,
      issuedAt: license.issuedAt,
      expiresAt: license.expiresAt,
      maxDevices: license.maxDevices,
      isOffline: license.isOffline,
      deviceFingerprint: license.deviceFingerprint);
  @override
  Future<int> saveWithDevice(LicenseModel license, String fingerprint) async {
    return licenses.transaction(() async {
      final old = await getCurrent();
      if (old != null && old.licenseKey == license.licenseKey) {
        if (old.payload == license.payload &&
            old.signature == license.signature) {
          final device = await devices.find(old.id!, fingerprint);
          if (device?.isActive != true ||
              old.status != 'active' ||
              old.deviceFingerprint != fingerprint) {
            throw StateError('Inactive');
          }
          return old.id!;
        }
        if (license.issuedAt.millisecondsSinceEpoch ~/ 1000 <
            old.issuedAt.millisecondsSinceEpoch ~/ 1000) {
          throw StateError('Older license');
        }
      }
      final id = await save(license);
      await devices.save(licenseId: id, fingerprint: fingerprint);
      return id;
    });
  }

  @override
  Future<bool> update(LicenseModel license) =>
      licenses.updateLicense(license.id!, license.status);
  @override
  Future<List<DeviceActivationModel>> getDevices(int id) async =>
      (await devices.getForLicense(id))
          .map(DeviceActivationModel.fromDb)
          .toList();
  @override
  Future<DeviceActivationModel?> findDevice(int id, String fingerprint) async {
    final row = await devices.find(id, fingerprint);
    return row == null ? null : DeviceActivationModel.fromDb(row);
  }

  @override
  Future<int> saveDevice(
          {required int licenseId,
          required String fingerprint,
          String? deviceName}) =>
      devices.save(
          licenseId: licenseId,
          fingerprint: fingerprint,
          deviceName: deviceName);
  @override
  Future<bool> deactivateDevice(int id) => licenses.transaction(() async {
        final current = await getCurrent();
        final key = current?.deviceFingerprint;
        if (current == null || current.id == null || key == null) return false;
        final row = await devices.find(current.id!, key);
        if (row == null || row.id != id || !row.isActive) return false;
        if (!await devices.deactivate(id)) return false;
        if (!await licenses.updateLicense(current.id!, 'inactive')) {
          throw StateError('Missing license');
        }
        return true;
      });
}
