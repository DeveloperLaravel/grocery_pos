import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/device_registration.dart';
import '../repositories/device_registrations_repository.dart';

@lazySingleton
class RegisterDevice {
  final DeviceRegistrationsRepository repository;
  RegisterDevice(this.repository);

  TaskEither<Exception, int> call({
    required String deviceUuid,
    required String deviceName,
    String deviceType = 'desktop',
    String? operatingSystem,
    String? osVersion,
    String? appVersion,
    String? deviceModel,
    String? registeredBy,
    bool isTrusted = false,
  }) =>
      repository.registerDevice(
        deviceUuid: deviceUuid,
        deviceName: deviceName,
        deviceType: deviceType,
        operatingSystem: operatingSystem,
        osVersion: osVersion,
        appVersion: appVersion,
        deviceModel: deviceModel,
        registeredBy: registeredBy,
        isTrusted: isTrusted,
      );
}

@lazySingleton
class GetDevices {
  final DeviceRegistrationsRepository repository;
  GetDevices(this.repository);

  TaskEither<Exception, List<DeviceRegistration>> call() =>
      repository.getAllDevices();
}

@lazySingleton
class GetActiveDevices {
  final DeviceRegistrationsRepository repository;
  GetActiveDevices(this.repository);

  TaskEither<Exception, List<DeviceRegistration>> call() =>
      repository.getActiveDevices();
}

@lazySingleton
class WatchDevices {
  final DeviceRegistrationsRepository repository;
  WatchDevices(this.repository);

  Stream<List<DeviceRegistration>> call() => repository.watchAllDevices();
}

@lazySingleton
class GetDeviceByUuid {
  final DeviceRegistrationsRepository repository;
  GetDeviceByUuid(this.repository);

  TaskEither<Exception, DeviceRegistration?> call(String uuid) =>
      repository.getByUuid(uuid);
}

@lazySingleton
class GetDeviceById {
  final DeviceRegistrationsRepository repository;
  GetDeviceById(this.repository);

  TaskEither<Exception, DeviceRegistration?> call(int id) =>
      repository.getById(id);
}

@lazySingleton
class UpdateDeviceLastSeen {
  final DeviceRegistrationsRepository repository;
  UpdateDeviceLastSeen(this.repository);

  TaskEither<Exception, bool> call(String uuid) =>
      repository.updateLastSeen(uuid);
}

@lazySingleton
class UpdateDeviceLastSync {
  final DeviceRegistrationsRepository repository;
  UpdateDeviceLastSync(this.repository);

  TaskEither<Exception, bool> call(String uuid) =>
      repository.updateLastSync(uuid);
}

@lazySingleton
class UpdateDeviceStatus {
  final DeviceRegistrationsRepository repository;
  UpdateDeviceStatus(this.repository);

  TaskEither<Exception, bool> call({
    required int id,
    required String status,
    required bool isActive,
  }) =>
      repository.updateStatus(
        id: id,
        status: status,
        isActive: isActive,
      );
}

@lazySingleton
class SetDeviceTrusted {
  final DeviceRegistrationsRepository repository;
  SetDeviceTrusted(this.repository);

  TaskEither<Exception, bool> call({
    required int id,
    required bool trusted,
  }) =>
      repository.setTrusted(id, trusted);
}

@lazySingleton
class DeleteDevice {
  final DeviceRegistrationsRepository repository;
  DeleteDevice(this.repository);

  TaskEither<Exception, int> call(int id) => repository.deleteDevice(id);
}

@lazySingleton
class GetActiveDeviceCount {
  final DeviceRegistrationsRepository repository;
  GetActiveDeviceCount(this.repository);

  TaskEither<Exception, int> call() => repository.getActiveCount();
}
