part of 'auth_bloc.dart';

@freezed
abstract class StaffAuthState with _$StaffAuthState {
  const factory StaffAuthState({
    @Default(false) bool busy,
    AuthStatus? status,
    String? error,
    String? destination,
  }) = _Ready;
}
