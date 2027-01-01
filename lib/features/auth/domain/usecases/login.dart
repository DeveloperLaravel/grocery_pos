import 'package:injectable/injectable.dart';
import 'credentials.dart';
import '../entities/auth_status.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class Login {
  final AuthRepository repo;
  Login(this.repo);
  Future<AuthStatus> call(String name, String password) async {
    validateLogin(name, password);
    return repo.login(name.trim(), password);
  }
}
