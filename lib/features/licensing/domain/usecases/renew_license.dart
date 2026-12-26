import 'package:injectable/injectable.dart';
import '../entities/license_entity.dart';
import '../repositories/license_repository.dart';

@injectable
class RenewLicense {
  final LicenseRepository repository;
  RenewLicense(this.repository);
  Future<LicenseEntity> call() =>
      repository.renew().run().then((r) => r.getOrElse((e) => throw e));
}
