import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/licensing/device/device_fingerprint_service.dart';
import '../../../../core/licensing/validator/license_validator.dart';
import '../../domain/entities/license_device_entity.dart';
import '../../domain/entities/license_entity.dart';
import '../../domain/repositories/license_repository.dart';
import '../datasources/local/license_local_datasource.dart';
import '../datasources/remote/license_remote_datasource.dart';
import '../models/license_model.dart';

@LazySingleton(as: LicenseRepository)
class LicenseRepositoryImpl implements LicenseRepository {
  final LicenseLocalDataSource local;
  final LicenseRemoteDataSource remote;
  final LicenseValidator validator;
  final DeviceFingerprintService fingerprint;
  LicenseRepositoryImpl(
      this.local, this.remote, this.validator, this.fingerprint);
  TaskEither<Exception, T> _try<T>(Future<T> Function() work) =>
      TaskEither.tryCatch(work, (e, _) => Exception(e.toString()));
  @override
  TaskEither<Exception, LicenseEntity?> getCurrent() => _try(local.getCurrent);
  @override
  TaskEither<Exception, LicenseEntity> activateOffline(
          {required LicenseEntity license}) =>
      _try(() async {
        final currentFingerprint = await fingerprint.getFingerprint();
        final claims = await validator.validateClaims(license,
            deviceFingerprint: currentFingerprint);
        if (claims == null)
          throw StateError('Invalid, expired, or device-bound license.');
        final model = LicenseModel(
            licenseKey: claims.licenseKey,
            payload: license.payload,
            signature: license.signature,
            status: 'active',
            issuedAt: claims.issuedAt,
            expiresAt: claims.expiresAt,
            maxDevices: claims.maxDevices,
            isOffline: true,
            deviceFingerprint: currentFingerprint);
        final id = await local.saveWithDevice(model, currentFingerprint);
        return LicenseModel(
            id: id,
            licenseKey: claims.licenseKey,
            payload: model.payload,
            signature: model.signature,
            status: model.status,
            issuedAt: claims.issuedAt,
            expiresAt: claims.expiresAt,
            maxDevices: claims.maxDevices,
            isOffline: true,
            deviceFingerprint: model.deviceFingerprint);
      });
  @override
  TaskEither<Exception, LicenseEntity> activate(String key) => _try(() async {
        final response =
            await remote.activate(key, await fingerprint.getFingerprint());
        return (await activateOffline(
                    license: LicenseModel(
                        licenseKey: response.licenseKey,
                        payload: response.payload,
                        signature: response.signature,
                        status: 'active',
                        issuedAt: DateTime.now().toUtc(),
                        expiresAt: DateTime.now().toUtc(),
                        maxDevices: 1,
                        isOffline: false))
                .run())
            .getOrElse((e) => throw e);
      });
  @override
  TaskEither<Exception, LicenseEntity> renew() =>
      _try(() async => throw UnsupportedError('Renewal is not configured.'));
  @override
  TaskEither<Exception, bool> validate() => _try(() async {
        final license = await local.getCurrent();
        if (license == null) return false;
        return await validator.validateClaims(
              license,
              deviceFingerprint: await fingerprint.getFingerprint(),
            ) !=
            null;
      });
  @override
  TaskEither<Exception, List<LicenseDeviceEntity>> getDevices() =>
      _try(() async {
        final license = await local.getCurrent();
        if (license?.id == null) return <LicenseDeviceEntity>[];
        return local.getDevices(license!.id!);
      });
  @override
  TaskEither<Exception, bool> deactivateDevice(int id) =>
      _try(() => local.deactivateDevice(id));
}
