import 'package:injectable/injectable.dart';
import '../entities/license_entity.dart';
import '../repositories/license_repository.dart';

@injectable
class GetCurrentLicense {
  final LicenseRepository repository;
  GetCurrentLicense(this.repository);
  Future<LicenseEntity?> call() => repository
      .getCurrent()
      .run()
      .then((r) => r.getOrElse((failure) => throw failure));
}
