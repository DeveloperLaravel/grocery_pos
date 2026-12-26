import 'package:freezed_annotation/freezed_annotation.dart';

part 'license_event.freezed.dart';

@freezed
sealed class LicenseEvent with _$LicenseEvent {
  const factory LicenseEvent.devices() = LoadDevices;
  const factory LicenseEvent.disable(int deviceId) = DisableDevice;
  const factory LicenseEvent.load() = LoadLicense;
  const factory LicenseEvent.validate() = ValidateCurrentLicense;
  const factory LicenseEvent.file(List<int> bytes) = ImportLicense;
  const factory LicenseEvent.online(String key) = RequestLicense;
  const factory LicenseEvent.renew() = RequestRenewal;
}
