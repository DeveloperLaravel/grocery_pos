import '../../domain/entities/license_entity.dart';

enum LicenseStatus { initial, loading, active, inactive, expired, failure }

class LicenseState {
  final LicenseStatus status;
  final LicenseEntity? license;
  final String? message;
  const LicenseState(
      {this.status = LicenseStatus.initial, this.license, this.message});
  LicenseState copyWith(
          {LicenseStatus? status, LicenseEntity? license, String? message}) =>
      LicenseState(
          status: status ?? this.status,
          license: license ?? this.license,
          message: message);
}
