import 'package:injectable/injectable.dart';
import '../entities/license_device_entity.dart';
import '../repositories/license_repository.dart';

@injectable
class GetLicensedDevices {
  final LicenseRepository repository;
  GetLicensedDevices(this.repository);
  Future<List<LicenseDeviceEntity>> call() => repository
      .getDevices()
      .run()
      .then((r) => r.getOrElse((failure) => throw failure));
}
