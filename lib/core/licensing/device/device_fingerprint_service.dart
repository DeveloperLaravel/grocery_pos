import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../storage/license_secure_storage.dart';

@lazySingleton
class DeviceFingerprintService {
  final LicenseSecureStorage storage;

  DeviceFingerprintService(this.storage);

  static const String _key = 'device_fingerprint';

  Future<String> getFingerprint() async {
    final existing = await storage.read(_key);

    if (existing != null && existing.isNotEmpty) {
      return existing;
    }

    final fingerprint = const Uuid().v4();

    await storage.write(_key, fingerprint);

    return fingerprint;
  }
}