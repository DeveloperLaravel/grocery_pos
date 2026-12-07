
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_registration_model.freezed.dart';

@freezed
abstract class DeviceRegistrationModel with _$DeviceRegistrationModel {
  const factory DeviceRegistrationModel({
    required int id,
    required String deviceUuid,
    required String deviceName,
    required String deviceType,
    String? operatingSystem,
    String? osVersion,
    String? appVersion,
    String? deviceModel,
    String? registeredBy,
    required String status,
    required bool isActive,
    required bool isTrusted,
    required DateTime registeredAt,
    DateTime? lastSeenAt,
    DateTime? lastSyncAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DeviceRegistrationModel;
}