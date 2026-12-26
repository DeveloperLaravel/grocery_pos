import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/license_entity.dart';
import '../../domain/entities/license_device_entity.dart';

part 'license_state.freezed.dart';

enum LicenseStatus { initial, loading, active, inactive, expired, failure }

@freezed
abstract class LicenseState with _$LicenseState {
  const factory LicenseState({
    @Default(LicenseStatus.initial) LicenseStatus status,
    LicenseEntity? license,
    @Default(<LicenseDeviceEntity>[]) List<LicenseDeviceEntity> devices,
    @Default(false) bool deviceDisabled,
    String? message,
  }) = _LicenseState;
}
