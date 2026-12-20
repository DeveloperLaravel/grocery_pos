import 'package:injectable/injectable.dart';

import '../../features/licensing/domain/repositories/license_repository.dart';

@lazySingleton
class LicenseGuard {
  final LicenseRepository repository;

  LicenseGuard(this.repository);

  Future<bool> canUseLicensedFeatures() async {
    final result = await repository.validate().run();

    return result.match(
      (failure) => false,
      (isValid) => isValid,
    );
  }
}