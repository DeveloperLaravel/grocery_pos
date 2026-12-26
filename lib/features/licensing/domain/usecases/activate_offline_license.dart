import 'package:injectable/injectable.dart';
import '../entities/license_entity.dart';
import '../repositories/license_repository.dart';

@injectable
class ActivateOfflineLicense {
  final LicenseRepository repository;
  ActivateOfflineLicense(this.repository);
  Future<LicenseEntity> call(LicenseEntity license) => repository
      .activateOffline(license: license)
      .run()
      .then((r) => r.getOrElse((e) => throw e));
}
