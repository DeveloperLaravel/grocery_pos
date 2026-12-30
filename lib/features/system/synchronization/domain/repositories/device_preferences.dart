typedef DeviceInfo = ({String version, String build});

abstract interface class DevicePreferences {
  Future<DeviceInfo> info();
  Future<void> setPhotos(bool value);
  Future<void> setCompact(bool value);
}
