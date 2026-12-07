
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_registration.freezed.dart';

@freezed
abstract class DeviceRegistration with _$DeviceRegistration {
  const factory DeviceRegistration({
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
  }) = _DeviceRegistration;
}