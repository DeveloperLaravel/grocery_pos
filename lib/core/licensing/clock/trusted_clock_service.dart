import 'package:injectable/injectable.dart';

import '../storage/license_secure_storage.dart';

@lazySingleton
class TrustedClockService {
  TrustedClockService(this.storage);
  final LicenseSecureStorage storage;
  Future<void> _tail = Future.value();

  Future<DateTime> now({
    bool firstActivation = false,
    Future<bool> Function()? checkFirstActivation,
  }) {
    final result = _tail.then((_) async {
      const key = 'license.lastUtcMillis';
      const backup = 'license.utcBackup';
      final primary = await storage.read(key);
      final secondary = await storage.read(backup);
      // Only a missing clock needs a database check for initial enrollment.
      if (primary == null &&
          secondary == null &&
          !firstActivation &&
          !(await checkFirstActivation?.call() ?? false)) {
        throw StateError('Missing clock reference');
      }
      final current = DateTime.now().toUtc();
      for (final saved in [primary, secondary].whereType<String>()) {
        final stamp = int.tryParse(saved);
        if (stamp == null ||
            stamp <= 0 ||
            current.millisecondsSinceEpoch < stamp) {
          throw StateError('Invalid clock reference or rollback');
        }
      }
      await storage.write(backup, current.millisecondsSinceEpoch.toString());
      await storage.write(key, current.millisecondsSinceEpoch.toString());
      return current;
    });
    _tail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
