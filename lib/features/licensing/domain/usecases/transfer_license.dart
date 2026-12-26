import 'package:injectable/injectable.dart';
import '../repositories/license_repository.dart';

@injectable
class TransferLicense {
  final LicenseRepository repository;
  TransferLicense(this.repository);
  Future<bool> call(int deviceId) => repository
      .deactivateDevice(deviceId)
      .run()
      .then((r) => r.getOrElse((_) => false));
}
