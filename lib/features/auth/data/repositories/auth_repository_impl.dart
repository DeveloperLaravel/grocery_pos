import 'package:injectable/injectable.dart';
import '../../domain/entities/auth_status.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../mappers/auth_mapper.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource source;
  AuthRepositoryImpl(this.source);
  @override
  Future<AuthStatus> status() async => (await source.status()).domain();
  @override
  Future<AuthStatus> login(String name, String password) async =>
      (await source.login(name, password)).domain();
  @override
  Future<AuthStatus> logout() async => (await source.logout()).domain();
  @override
  Future<AuthStatus> createManager(String name, String password) async =>
      (await source.createManager(name, password)).domain();
  @override
  Future<AuthStatus> changePassword(String password, String next) async =>
      (await source.changePassword(password, next)).domain();
}
