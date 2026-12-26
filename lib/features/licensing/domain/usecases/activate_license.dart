import 'package:injectable/injectable.dart';
import '../entities/license_entity.dart';
import '../repositories/license_repository.dart';

@injectable
class ActivateLicense {
  final LicenseRepository repository;
  ActivateLicense(this.repository);
  Future<LicenseEntity> call(String key) =>
      repository.activate(key).run().then((r) => r.getOrElse((e) => throw e));
}
