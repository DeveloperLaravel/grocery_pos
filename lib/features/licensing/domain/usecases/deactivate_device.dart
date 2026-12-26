import 'package:injectable/injectable.dart';
import '../repositories/license_repository.dart';

@injectable
class DeactivateDevice {
  final LicenseRepository repository;
  DeactivateDevice(this.repository);
  Future<bool> call(int id) => repository
      .deactivateDevice(id)
      .run()
      .then((r) => r.getOrElse((failure) => throw failure));
}
