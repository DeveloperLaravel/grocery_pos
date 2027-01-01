import 'package:injectable/injectable.dart';
import '../../../../core/staff/access.dart';
import '../../domain/usecases/get_auth_status.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/create_manager.dart';
import '../../domain/usecases/change_password.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/auth_status.dart';
part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class StaffAuthBloc extends Bloc<StaffAuthEvent, StaffAuthState> {
  StaffAuthBloc(
    GetAuthStatus status,
    Login login,
    Logout logout,
    CreateManager createManager,
    ChangePassword changePassword,
  ) : super(const StaffAuthState()) {
    on<StaffAuthEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, destination: null));
      try {
        final result = await switch (event) {
          _GetAuthStatus() => status(),
          _Login(:final name, :final password) => login(name, password),
          _Logout() => logout(),
          _CreateManager(:final name, :final password, :final confirmation) =>
            createManager(name, password, confirmation),
          _ChangePassword(:final password, :final next) => changePassword(
            password,
            next,
          ),
        };
        emit(
          StaffAuthState(
            status: result,
            error: result.auditFailed ? 'تم الخروج وتعذر حفظ سجل النشاط' : null,
            destination: event is _GetAuthStatus
                ? null
                : result.user == null
                ? '/staff-login'
                : '/home',
          ),
        );
      } catch (e) {
        final message = e is StaffError ? e.message : 'تعذر إتمام العملية';
        AuthStatus? current;
        if (event is _ChangePassword) {
          try {
            current = await status();
          } catch (_) {}
        }
        emit(
          StaffAuthState(
            status: event is _ChangePassword ? current : state.status,
            error: message,
            destination: event is _ChangePassword && current?.user == null
                ? '/staff-login'
                : null,
          ),
        );
      }
    });
  }
}
