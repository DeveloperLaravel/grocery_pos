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
  @override Future<LicenseModel?> getCurrent() async {
    final row = await licenses.getCurrent(); return row == null ? null : LicenseModel.fromDb(row);
  }
  @override Future<int> save(LicenseModel license) => licenses.save(licenseKey: license.licenseKey, payload: license.payload, signature: license.signature, status: license.status, issuedAt: license.issuedAt, expiresAt: license.expiresAt, maxDevices: license.maxDevices, isOffline: license.isOffline, deviceFingerprint: license.deviceFingerprint);
  @override Future<int> saveWithDevice(LicenseModel license, String fingerprint) async {
    return licenses.db.transaction(() async {
      final id = await save(license);
      await devices.save(licenseId: id, fingerprint: fingerprint);
      return id;
    });
  }
  @override Future<bool> update(LicenseModel license) => licenses.updateLicense(license.id!, license.status);
  @override Future<List<DeviceActivationModel>> getDevices(int id) async =>
      (await devices.getForLicense(id)).map(DeviceActivationModel.fromDb).toList();
  @override Future<DeviceActivationModel?> findDevice(int id, String fingerprint) async {
    final row = await devices.find(id, fingerprint); return row == null ? null : DeviceActivationModel.fromDb(row);
  }
  @override Future<int> saveDevice({required int licenseId, required String fingerprint, String? deviceName}) =>
      devices.save(licenseId: licenseId, fingerprint: fingerprint, deviceName: deviceName);
  @override Future<bool> deactivateDevice(int id) => devices.deactivate(id);
}
