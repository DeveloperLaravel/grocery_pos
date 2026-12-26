import 'package:injectable/injectable.dart';
import 'package:pos_license/pos_license.dart';

import '../storage/license_secure_storage.dart';

@lazySingleton
class DeviceFingerprintService {
  final LicenseSecureStorage storage;

  DeviceFingerprintService(this.storage);

  static const String _key = 'device_fingerprint';

  Future<String>? _pending;

  Future<String> getFingerprint() =>
      _pending ??= _readOrCreate().whenComplete(() => _pending = null);

  Future<String> _readOrCreate() => InstallationId.resolve(
    () => storage.read(_key),
    (id) => storage.write(_key, id),
  );
}
