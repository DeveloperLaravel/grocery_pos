import 'package:injectable/injectable.dart';
import '../entities/auth_status.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class Logout {
  final AuthRepository repo;
  Logout(this.repo);
  Future<AuthStatus> call() async {
    return repo.logout();
  }
}
