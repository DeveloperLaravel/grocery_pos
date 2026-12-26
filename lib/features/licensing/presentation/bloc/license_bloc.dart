import '../../../../core/error/failure.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/activate_license.dart';
import '../../domain/usecases/get_current_license.dart';
import '../../domain/usecases/import_license.dart';
import '../../domain/usecases/renew_license.dart';
import '../../domain/usecases/validate_license.dart';
import '../../domain/usecases/get_licensed_devices.dart';
import '../../domain/usecases/deactivate_device.dart';
import 'license_event.dart';
import 'license_state.dart';

@injectable
class LicenseBloc extends Bloc<LicenseEvent, LicenseState> {
  LicenseBloc(
      GetCurrentLicense current,
      ValidateLicense validate,
      ImportLicenseFile importFile,
      ActivateLicense activate,
      RenewLicense renew,
      GetLicensedDevices devices,
      DeactivateDevice disable)
      : super(const LicenseState()) {
    on<LicenseEvent>((event, emit) async {
      if (state.status == LicenseStatus.loading) return;
      emit(state.copyWith(status: LicenseStatus.loading, message: null));
      try {
        if (event is DisableDevice) {
          final changed = await disable(event.deviceId);
          if (!changed) throw StateError('Inactive device');
          if (!emit.isDone) {
            emit(const LicenseState(
                status: LicenseStatus.inactive, deviceDisabled: true));
          }
          return;
        }
        if (event is LoadDevices) {
          final rows = await devices();
          if (!emit.isDone) {
            emit(LicenseState(
              status:
                  rows.isEmpty ? LicenseStatus.inactive : LicenseStatus.active,
              devices: rows,
            ));
          }
          return;
        }
        final license = switch (event) {
          ImportLicense(:final bytes) => await importFile(bytes),
          RequestLicense(:final key) => await activate(key),
          RequestRenewal() => await renew(),
          _ => await current(),
        };
        final valid = license != null && await validate();
        if (emit.isDone) return;
        emit(LicenseState(
          license: license,
          status: license == null
              ? LicenseStatus.inactive
              : valid
                  ? LicenseStatus.active
                  : LicenseStatus.failure,
          message: license != null && !valid
              ? 'الترخيص غير صالح. راجع الجهاز والتوقيع ووقت النظام.'
              : null,
        ));
      } on LicenseFailure catch (e) {
        if (!emit.isDone) {
          emit(state.copyWith(
              status: e.code == 'expired'
                  ? LicenseStatus.expired
                  : LicenseStatus.failure,
              message: e.message));
        }
      } catch (_) {
        if (!emit.isDone) {
          emit(state.copyWith(
              status: LicenseStatus.failure,
              message: event is LoadDevices || event is DisableDevice
                  ? 'تعذر تحديث الأجهزة. أعد المحاولة.'
                  : 'تعذر التحقق. راجع الملف والمفتاح والجهاز ووقت النظام.'));
        }
      }
    });
  }
}
