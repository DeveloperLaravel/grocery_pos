import 'package:grocery_pos/core/settings/app_settings_controller.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../domain/repositories/device_preferences.dart';

class LocalDevicePreferences implements DevicePreferences {
  final AppSettingsController controller;
  const LocalDevicePreferences(this.controller);
  @override
  Future<DeviceInfo> info() async {
    final package = await PackageInfo.fromPlatform();
    return (version: package.version, build: package.buildNumber);
  }

  @override
  Future<void> setPhotos(bool value) => controller.setCounterPhotos(value);
  @override
  Future<void> setCompact(bool value) => controller.setCompactMode(value);
}
