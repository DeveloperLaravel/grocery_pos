import '../entities/auth_status.dart';

abstract interface class AuthRepository {
  Future<AuthStatus> status();
  Future<AuthStatus> login(String name, String password);
  Future<AuthStatus> logout();
  Future<AuthStatus> createManager(String name, String password);
  Future<AuthStatus> changePassword(String password, String next);
}
