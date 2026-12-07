
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/device_registration.dart';
import '../models/device_registration_model.dart';

extension DeviceRegistrationDbMapper on DeviceRegistrationDb {
  DeviceRegistrationModel toModel() {
    return DeviceRegistrationModel(
      id: id,
      deviceUuid: deviceUuid,
      deviceName: deviceName,
      deviceType: deviceType,
      operatingSystem: operatingSystem,
      osVersion: osVersion,
      appVersion: appVersion,
      deviceModel: deviceModel,
      registeredBy: registeredBy,
      status: status,
      isActive: isActive,
      isTrusted: isTrusted,
      registeredAt: registeredAt,
      lastSeenAt: lastSeenAt,
      lastSyncAt: lastSyncAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension DeviceRegistrationModelMapper
    on DeviceRegistrationModel {
  DeviceRegistration toEntity() {
    return DeviceRegistration(
      id: id,
      deviceUuid: deviceUuid,
      deviceName: deviceName,
      deviceType: deviceType,
      operatingSystem: operatingSystem,
      osVersion: osVersion,
      appVersion: appVersion,
      deviceModel: deviceModel,
      registeredBy: registeredBy,
      status: status,
      isActive: isActive,
      isTrusted: isTrusted,
      registeredAt: registeredAt,
      lastSeenAt: lastSeenAt,
      lastSyncAt: lastSyncAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}