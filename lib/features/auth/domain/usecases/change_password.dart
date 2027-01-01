import 'package:injectable/injectable.dart';
import 'credentials.dart';
import '../entities/auth_status.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class ChangePassword {
  final AuthRepository repo;
  ChangePassword(this.repo);
  Future<AuthStatus> call(String password, String next) async {
    validatePassword(next);
    return repo.changePassword(password, next);
  }
}
