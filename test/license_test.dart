import 'dart:convert';
import 'dart:io';
import 'package:grocery_pos/features/developer/data/repositories/local_developer_repository.dart';
import 'package:grocery_pos/features/developer/domain/repositories/developer.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/database/daos/licensing/local_licenses_dao.dart';
import 'package:grocery_pos/core/database/daos/licensing/activated_devices_dao.dart';
import 'package:grocery_pos/core/licensing/clock/trusted_clock_service.dart';
import 'package:grocery_pos/core/licensing/storage/license_secure_storage.dart';
import 'package:grocery_pos/core/licensing/device/device_fingerprint_service.dart';
import 'package:grocery_pos/core/licensing/crypto/license_signature_verifier.dart';
import 'package:grocery_pos/core/licensing/validator/license_validator.dart';
import 'package:grocery_pos/features/licensing/data/datasources/local/license_local_datasource_impl.dart';
import 'package:grocery_pos/features/licensing/data/datasources/remote/license_remote_datasource_impl.dart';
import 'package:grocery_pos/features/licensing/data/repositories/license_repository_impl.dart';
import 'package:grocery_pos/features/licensing/domain/usecases/activate_offline_license.dart';
import 'package:grocery_pos/features/licensing/domain/usecases/import_license.dart';
import 'package:grocery_pos/features/developer/data/datasources/developer_source.dart';
class MemoryStorage implements LicenseSecureStorage {
  final values = {'device_fingerprint': 'device'};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

void main() {
  const path = String.fromEnvironment('TEST_LICENSE');
  const fixtures = String.fromEnvironment('TEST_ISSUER_DIR');
  if (fixtures.isNotEmpty) {
    test(
      'manager developer envelope is bound to permissions, device and time',
      () async {
        final cfg = jsonDecode(
          await File('$fixtures/developer_config.json').readAsString(),
        );
        final doc = await File('$fixtures/developer.json').readAsString();
        Future<DeveloperLicense?> check(String id, DateTime now) =>
            LocalDeveloperRepository.verifyDocument(
              doc,
              cfg['DEVELOPER_PUBLIC_KEY'],
              () async => id,
              () async => now,
            );
        final now = DateTime.now();
        expect(
          (await check(
            '12345678-1234-4123-8123-123456789abc',
            now,
          ))!.permissions,
          equals({Permission.dashboard, Permission.logs}),
        );
        expect(await check('other', now), isNull);
        expect(
          await check(
            '12345678-1234-4123-8123-123456789abc',
            now.add(const Duration(days: 1)),
          ),
          isNull,
        );
      },
    );
  }
  test('clock rollback is rejected', () async {
    final storage = MemoryStorage();
    storage.values['license.lastUtcMillis'] = '9999999999999';
    await expectLater(TrustedClockService(storage).now(), throwsStateError);
  });
  test(
    'only initial enrollment requires access to the licensing tables',
    () async {
      final storage = MemoryStorage();
      final clock = TrustedClockService(storage);
      await expectLater(
        clock.now(checkFirstActivation: () async => false),
        throwsStateError,
      );
      await clock.now(checkFirstActivation: () async => true);
      await clock.now(
        checkFirstActivation: () async => throw StateError('offline'),
      );
      storage.values['license.utcBackup'] = '9999999999999';
      await expectLater(
        clock.now(checkFirstActivation: () async => true),
        throwsStateError,
      );
    },
  );
  test(
    'issuer file activates once and remains bound to installation',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final storage = MemoryStorage();
      const device = String.fromEnvironment(
        'TEST_DEVICE',
        defaultValue: 'device',
      );
      storage.values['device_fingerprint'] = device;
      final repo = LicenseRepositoryImpl(
        LicenseLocalDataSourceImpl(
          LocalLicensesDao(db),
          ActivatedDevicesDao(db),
        ),
        LicenseRemoteDataSourceImpl(),
        LicenseValidator(
          LicenseSignatureVerifier(),
          TrustedClockService(storage),
        ),
        DeviceFingerprintService(storage),
      );
      if (fixtures.isNotEmpty &&
          const bool.fromEnvironment('DEVELOPER_BUILD')) {
        final secure = MemoryStorage();
        secure.values['device_fingerprint'] =
            '12345678-1234-4123-8123-123456789abc';
       LocalDeveloperRepository restart() => LocalDeveloperRepository(
  DeveloperSource(
    db,
    TrustedClockService(secure),
    DeviceFingerprintService(secure),
    repo,
  ),
);
        final doc = await File('$fixtures/developer.json').readAsString();
        final grant = await restart().activate(doc);
        expect(grant!.permissions, {Permission.dashboard, Permission.logs});
        final altered = jsonDecode(doc);
        altered['signature'] = base64Encode(List.filled(64, 0));
        await expectLater(
          restart().activate(jsonEncode(altered)),
          throwsA(anything),
        );
        expect((await restart().verify())!.permissions, grant.permissions);
        expect(
          await DeveloperGuard(restart()).allows(Permission.saleOverride),
          isFalse,
        );
        secure.values['device_fingerprint'] = 'other';
        expect(await DeveloperGuard(restart()).access(), isEmpty);
      }
      final install = ImportLicenseFile(ActivateOfflineLicense(repo));
      final file = File(path);
      if (fixtures.isNotEmpty) {
        await expectLater(
          install(await File('$fixtures/expired.license').readAsBytes()),
          throwsA(anything),
        );
        storage.values['device_fingerprint'] = 'other';
        await expectLater(install(await file.readAsBytes()), throwsA(anything));
        storage.values['device_fingerprint'] = device;
      }
      final first = await install(await file.readAsBytes());
      expect((await install(await file.readAsBytes())).id, first.id);
      expect((await repo.validate().run()).getOrElse((_) => false), isTrue);
      storage.values.remove('license.lastUtcMillis');
      expect((await repo.validate().run()).getOrElse((_) => false), isTrue);
      expect(storage.values['license.lastUtcMillis'], isNotNull);
      final reference = storage.values.remove('license.utcBackup')!;
      storage.values.remove('license.lastUtcMillis');
      expect((await repo.validate().run()).getOrElse((_) => true), isFalse);
      await expectLater(install(await file.readAsBytes()), throwsA(anything));
      expect(storage.values['license.lastUtcMillis'], isNull);
      storage.values['license.utcBackup'] = reference;
      expect((await repo.validate().run()).getOrElse((_) => false), isTrue);
      final tampered = jsonDecode(await file.readAsString());
      final payload = jsonDecode(tampered['payload']);
      payload['customer'] = '${payload['customer']} تعديل';
      tampered['payload'] = jsonEncode(payload);
      await expectLater(
        install(utf8.encode(jsonEncode(tampered))),
        throwsA(anything),
      );
      if (fixtures.isNotEmpty) {
        await install(await File('$fixtures/renewal.license').readAsBytes());
        expect((await repo.validate().run()).getOrElse((_) => false), isTrue);
      }
      storage.values['device_fingerprint'] = 'other';
      expect((await repo.validate().run()).getOrElse((_) => true), isFalse);
    },
    skip: path.isEmpty,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
