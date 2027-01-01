import 'package:injectable/injectable.dart';
import 'credentials.dart';
import '../../../../core/staff/access.dart';
import '../entities/auth_status.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class CreateManager {
  final AuthRepository repo;
  CreateManager(this.repo);
  Future<AuthStatus> call(
    String name,
    String password,
    String confirmation,
  ) async {
    validateLogin(name, password);
    validatePassword(password);
    if (password != confirmation) {
      throw const StaffError('كلمتا المرور غير متطابقتين');
    }
    return repo.createManager(name.trim(), password);
  }
}
