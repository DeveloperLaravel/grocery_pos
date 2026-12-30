import '../repositories/device_preferences.dart';

enum DisplayOption { compact, photos }

class ManageDeviceOptions {
  final DevicePreferences repository;
  const ManageDeviceOptions(this.repository);
  Future<DeviceInfo> info() => repository.info();
  Future<void> change(DisplayOption option, bool value) => switch (option) {
    DisplayOption.compact => repository.setCompact(value),
    DisplayOption.photos => repository.setPhotos(value),
  };
}
