
import '../models/device_registration_model.dart';

abstract interface class DeviceRegistrationsLocalDataSource {
  Future<int> registerDevice({
    required String deviceUuid,
    required String deviceName,
    String deviceType,
    String? operatingSystem,
    String? osVersion,
    String? appVersion,
    String? deviceModel,
    String? registeredBy,
    bool isTrusted,
  });

  Future<List<DeviceRegistrationModel>> getAllDevices();

  Future<List<DeviceRegistrationModel>> getActiveDevices();

  Stream<List<DeviceRegistrationModel>> watchAllDevices();

  Future<DeviceRegistrationModel?> getByUuid(String uuid);

  Future<DeviceRegistrationModel?> getById(int id);

  Future<bool> updateLastSeen(String uuid);

  Future<bool> updateLastSync(String uuid);

  Future<bool> updateStatus({
    required int id,
    required String status,
    required bool isActive,
  });

  Future<bool> setTrusted(int id, bool trusted);

  Future<int> deleteDevice(int id);

  Future<int> getActiveCount();
}