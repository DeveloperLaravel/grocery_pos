import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/device_registration.dart';
import '../../domain/repositories/device_registrations_repository.dart';
import '../datasources/device_registrations_local_datasource.dart';
import '../mappers/device_registration_mapper.dart';

@LazySingleton(as: DeviceRegistrationsRepository)
class DeviceRegistrationsRepositoryImpl
    implements DeviceRegistrationsRepository {
  final DeviceRegistrationsLocalDataSource local;

  DeviceRegistrationsRepositoryImpl(this.local);

  @override
  TaskEither<Exception, int> registerDevice({
    required String deviceUuid,
    required String deviceName,
    String deviceType = 'desktop',
    String? operatingSystem,
    String? osVersion,
    String? appVersion,
    String? deviceModel,
    String? registeredBy,
    bool isTrusted = false,
  }) {
    return TaskEither.tryCatch(
      () => local.registerDevice(
        deviceUuid: deviceUuid,
        deviceName: deviceName,
        deviceType: deviceType,
        operatingSystem: operatingSystem,
        osVersion: osVersion,
        appVersion: appVersion,
        deviceModel: deviceModel,
        registeredBy: registeredBy,
        isTrusted: isTrusted,
      ),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, List<DeviceRegistration>> getAllDevices() {
    return TaskEither.tryCatch(
      local.getAllDevices,
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<Exception, List<DeviceRegistration>> getActiveDevices() {
    return TaskEither.tryCatch(
      local.getActiveDevices,
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<DeviceRegistration>> watchAllDevices() {
    return local.watchAllDevices().map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, DeviceRegistration?> getByUuid(String uuid) {
    return TaskEither.tryCatch(
      () => local.getByUuid(uuid),
      (e, s) => Exception(e.toString()),
    ).map((item) => item?.toEntity());
  }

  @override
  TaskEither<Exception, DeviceRegistration?> getById(int id) {
    return TaskEither.tryCatch(
      () => local.getById(id),
      (e, s) => Exception(e.toString()),
    ).map((item) => item?.toEntity());
  }

  @override
  TaskEither<Exception, bool> updateLastSeen(String uuid) {
    return TaskEither.tryCatch(
      () => local.updateLastSeen(uuid),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> updateLastSync(String uuid) {
    return TaskEither.tryCatch(
      () => local.updateLastSync(uuid),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> updateStatus({
    required int id,
    required String status,
    required bool isActive,
  }) {
    return TaskEither.tryCatch(
      () => local.updateStatus(
        id: id,
        status: status,
        isActive: isActive,
      ),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> setTrusted(int id, bool trusted) {
    return TaskEither.tryCatch(
      () => local.setTrusted(id, trusted),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteDevice(int id) {
    return TaskEither.tryCatch(
      () => local.deleteDevice(id),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> getActiveCount() {
    return TaskEither.tryCatch(
      local.getActiveCount,
      (e, s) => Exception(e.toString()),
    );
  }
}
