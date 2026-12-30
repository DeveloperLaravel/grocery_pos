import 'package:injectable/injectable.dart';
import '../entities/developer_license.dart';
import '../repositories/developer_repository.dart';

@injectable
class ActivateDeveloper {
  final DeveloperImportRepository imports;
  final DeveloperRepository repository;
  ActivateDeveloper(this.imports, this.repository);
  Future<String> fingerprint() => imports.fingerprint();
  Future<bool> call({required bool pick}) async {
    final result = pick
        ? await imports.selectAndActivate()
        : await repository.verify();
    if (result == null) return false;
    if (!result.permissions.contains(Permission.dashboard)) {
      throw const ActivationFailure('الترخيص لا يشمل لوحة المطور.');
    }
    return true;
  }
}
