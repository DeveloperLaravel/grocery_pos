
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/system/device_registrations_dao.dart';
import '../mappers/device_registration_mapper.dart';
import '../models/device_registration_model.dart';
import 'device_registrations_local_datasource.dart';

@LazySingleton(as: DeviceRegistrationsLocalDataSource)
class DeviceRegistrationsLocalDataSourceImpl
    implements DeviceRegistrationsLocalDataSource {
  final DeviceRegistrationsDao dao;

  DeviceRegistrationsLocalDataSourceImpl(this.dao);

  @override
  Future<int> registerDevice({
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
    return dao.registerDevice(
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

  @override
  Future<List<DeviceRegistrationModel>> getAllDevices() async {
    final items = await dao.getAllDevices();
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<DeviceRegistrationModel>> getActiveDevices() async {
    final items = await dao.getActiveDevices();
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<DeviceRegistrationModel>> watchAllDevices() {
    return dao.watchAllDevices().map(
      (items) => items.map((e) => e.toModel()).toList(),
    );
  }

  @override
  Future<DeviceRegistrationModel?> getByUuid(String uuid) async {
    final item = await dao.getByUuid(uuid);
    return item?.toModel();
  }

  @override
  Future<DeviceRegistrationModel?> getById(int id) async {
    final item = await dao.getById(id);
    return item?.toModel();
  }

  @override
  Future<bool> updateLastSeen(String uuid) =>
      dao.updateLastSeen(uuid);

  @override
  Future<bool> updateLastSync(String uuid) =>
      dao.updateLastSync(uuid);

  @override
  Future<bool> updateStatus({
    required int id,
    required String status,
    required bool isActive,
  }) {
    return dao.updateStatus(
      id: id,
      status: status,
      isActive: isActive,
    );
  }

  @override
  Future<bool> setTrusted(int id, bool trusted) =>
      dao.setTrusted(id, trusted);

  @override
  Future<int> deleteDevice(int id) =>
      dao.deleteDevice(id);

  @override
  Future<int> getActiveCount() => dao.getActiveCount();
}
