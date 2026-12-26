import '../../../../core/error/failure.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/license_device_entity.dart';
import '../entities/license_entity.dart';

abstract interface class LicenseRepository {
  TaskEither<Failure, LicenseEntity?> getCurrent();
  TaskEither<Failure, LicenseEntity> activateOffline(
      {required LicenseEntity license});
  TaskEither<Failure, LicenseEntity> activate(String licenseKey);
  TaskEither<Failure, LicenseEntity> renew();
  TaskEither<Failure, bool> validate();
  TaskEither<Failure, List<LicenseDeviceEntity>> getDevices();
  TaskEither<Failure, bool> deactivateDevice(int id);
}
