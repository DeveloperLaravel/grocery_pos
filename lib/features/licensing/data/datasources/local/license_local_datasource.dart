import '../../models/device_activation_model.dart';
import '../../models/license_model.dart';

abstract interface class LicenseLocalDataSource {
  Future<LicenseModel?> getCurrent();
  Future<int> save(LicenseModel license);
  Future<int> saveWithDevice(LicenseModel license, String fingerprint);
  Future<bool> update(LicenseModel license);
  Future<List<DeviceActivationModel>> getDevices(int licenseId);
  Future<DeviceActivationModel?> findDevice(int licenseId, String fingerprint);
  Future<int> saveDevice(
      {required int licenseId,
      required String fingerprint,
      String? deviceName});
  Future<bool> deactivateDevice(int id);
}
