import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_current_license.dart';
import '../../domain/usecases/validate_license.dart';
import 'license_event.dart';
import 'license_state.dart';

@injectable
class LicenseBloc extends Bloc<LicenseEvent, LicenseState> {
  final GetCurrentLicense getCurrent;
  final ValidateLicense validate;
  LicenseBloc(this.getCurrent, this.validate) : super(const LicenseState()) {
    on<LoadLicense>(_load);
    on<ValidateCurrentLicense>(_validate);
  }
  Future<void> _load(LoadLicense event, Emitter<LicenseState> emit) async {
    emit(state.copyWith(status: LicenseStatus.loading));
    try {
      final license = await getCurrent();
      if (license == null) {
        emit(state.copyWith(status: LicenseStatus.inactive));
        return;
      }
      final valid = await validate();
      emit(state.copyWith(
        status: valid ? LicenseStatus.active : LicenseStatus.expired,
        license: license,
      ));
    } catch (e) {
      emit(
          state.copyWith(status: LicenseStatus.failure, message: e.toString()));
    }
  }

  Future<void> _validate(
      ValidateCurrentLicense event, Emitter<LicenseState> emit) async {
    emit(state.copyWith(status: LicenseStatus.loading));
    final valid = await validate();
    emit(state.copyWith(
        status: valid ? LicenseStatus.active : LicenseStatus.expired));
  }
}
