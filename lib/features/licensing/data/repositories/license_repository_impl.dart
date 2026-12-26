import '../../../../core/error/failure.dart';
import '../../../../core/licensing/claims/license_claims.dart';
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
  TaskEither<Failure, T> _try<T>(Future<T> Function() work) =>
      TaskEither.tryCatch(
          work, (e, _) => e is Failure ? e : const LicenseFailure());
  @override
  TaskEither<Failure, LicenseEntity?> getCurrent() => _try(local.getCurrent);
  @override
  TaskEither<Failure, LicenseEntity> activateOffline(
          {required LicenseEntity license}) =>
      _install(license, true);

  TaskEither<Failure, LicenseEntity> _install(
          LicenseEntity license, bool offline) =>
      _try(() async {
        final currentFingerprint = await fingerprint.getFingerprint();
        final claims = await validator.checked(license,
            firstActivation: await local.getCurrent() == null,
            deviceFingerprint: currentFingerprint);

        final model = LicenseModel(
            licenseKey: claims.licenseKey,
            payload: license.payload,
            signature: license.signature,
            status: 'active',
            issuedAt: claims.issuedAt,
            expiresAt: claims.expiresAt,
            maxDevices: claims.maxDevices,
            isOffline: offline,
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
            isOffline: offline,
            deviceFingerprint: model.deviceFingerprint);
      });
  @override
  TaskEither<Failure, LicenseEntity> activate(String key) =>
      _online(key.trim());

  @override
  TaskEither<Failure, LicenseEntity> renew() => _online(null);

  TaskEither<Failure, LicenseEntity> _online(String? key) => _try(() async {
        final id = await fingerprint.getFingerprint();
        final currentKey = key ?? (await local.getCurrent())?.licenseKey;
        if (currentKey == null || currentKey.isEmpty) {
          throw const LicenseFailure();
        }
        final response = key == null
            ? await remote.renew(currentKey, id)
            : await remote.activate(currentKey, id);
        final claims = LicenseClaims.fromPayload(response.payload);
        final result = await _install(
                LicenseModel(
                  licenseKey: currentKey,
                  payload: response.payload,
                  signature: response.signature,
                  status: 'pending',
                  issuedAt: claims.issuedAt,
                  expiresAt: claims.expiresAt,
                  maxDevices: claims.maxDevices,
                  isOffline: false,
                ),
                false)
            .run();
        return result.getOrElse((failure) => throw failure);
      });

  @override
  TaskEither<Failure, bool> validate() => _try(() async {
        final license = await local.getCurrent();
        if (license == null ||
            license.id == null ||
            license.status != 'active') {
          return false;
        }
        final id = await fingerprint.getFingerprint();
        if (id != license.deviceFingerprint) return false;
        final device = await local.findDevice(license.id!, id);
        if (device == null || !device.isActive) return false;
        try {
          await validator.checked(license, deviceFingerprint: id);
          return true;
        } on LicenseFailure catch (e) {
          if (e.code == 'expired') rethrow;
          return false;
        }
      });
  @override
  TaskEither<Failure, List<LicenseDeviceEntity>> getDevices() => _try(() async {
        final license = await local.getCurrent();
        if (license?.id == null) return <LicenseDeviceEntity>[];
        final id = await fingerprint.getFingerprint();
        final row = await local.findDevice(license!.id!, id);
        return row == null
            ? <LicenseDeviceEntity>[]
            : <LicenseDeviceEntity>[row];
      });
  @override
  TaskEither<Failure, bool> deactivateDevice(int id) => _try(() async {
        final current = await local.getCurrent();
        if (current == null ||
            current.deviceFingerprint != await fingerprint.getFingerprint()) {
          return false;
        }
        return local.deactivateDevice(id);
      });
}
