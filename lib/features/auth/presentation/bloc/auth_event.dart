part of 'auth_bloc.dart';

@Freezed(toStringOverride: false)
sealed class StaffAuthEvent with _$StaffAuthEvent {
  const factory StaffAuthEvent.status() = _GetAuthStatus;
  const factory StaffAuthEvent.login(String name, String password) = _Login;
  const factory StaffAuthEvent.logout() = _Logout;
  const factory StaffAuthEvent.createManager(
    String name,
    String password,
    String confirmation,
  ) = _CreateManager;
  const factory StaffAuthEvent.changePassword(String password, String next) =
      _ChangePassword;
}
