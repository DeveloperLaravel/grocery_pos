import 'package:fpdart/fpdart.dart';
import '../entities/license_device_entity.dart';
import '../entities/license_entity.dart';

abstract interface class LicenseRepository {
  TaskEither<Exception, LicenseEntity?> getCurrent();
  TaskEither<Exception, LicenseEntity> activateOffline({required LicenseEntity license});
  TaskEither<Exception, LicenseEntity> activate(String licenseKey);
  TaskEither<Exception, LicenseEntity> renew();
  TaskEither<Exception, bool> validate();
  TaskEither<Exception, List<LicenseDeviceEntity>> getDevices();
  TaskEither<Exception, bool> deactivateDevice(int id);
}
