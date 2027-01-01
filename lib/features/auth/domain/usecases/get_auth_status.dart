import 'package:injectable/injectable.dart';
import '../entities/auth_status.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class GetAuthStatus {
  final AuthRepository repo;
  GetAuthStatus(this.repo);
  Future<AuthStatus> call() async {
    return repo.status();
  }
}
