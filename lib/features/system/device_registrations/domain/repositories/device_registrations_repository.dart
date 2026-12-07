
import 'package:fpdart/fpdart.dart';

import '../entities/device_registration.dart';

abstract interface class DeviceRegistrationsRepository {
  TaskEither<Exception, int> registerDevice({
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

  TaskEither<Exception, List<DeviceRegistration>> getAllDevices();

  TaskEither<Exception, List<DeviceRegistration>> getActiveDevices();

  Stream<List<DeviceRegistration>> watchAllDevices();

  TaskEither<Exception, DeviceRegistration?> getByUuid(String uuid);

  TaskEither<Exception, DeviceRegistration?> getById(int id);

  TaskEither<Exception, bool> updateLastSeen(String uuid);

  TaskEither<Exception, bool> updateLastSync(String uuid);

  TaskEither<Exception, bool> updateStatus({
    required int id,
    required String status,
    required bool isActive,
  });

  TaskEither<Exception, bool> setTrusted(int id, bool trusted);

  TaskEither<Exception, int> deleteDevice(int id);

  TaskEither<Exception, int> getActiveCount();
}