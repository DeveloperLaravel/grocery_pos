import 'package:injectable/injectable.dart';
import '../repositories/license_repository.dart';

@injectable
class ValidateLicense {
  final LicenseRepository repository;
  ValidateLicense(this.repository);
  Future<bool> call() => repository
      .validate()
      .run()
      .then((r) => r.getOrElse((failure) => throw failure));
}
