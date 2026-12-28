import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';

/// Read the existing registration without generating a new identity.
@lazySingleton
class PosInstallation {
  static const key = 'pos.installation.id.v1';
  final SharedPreferences preferences;
  PosInstallation(this.preferences);
  String? get currentId {
    final id = preferences.getString(key);
    return id == null || id.trim().isEmpty ? null : id;
  }

  Future<String>? _pending;

  Future<String> installationId() =>
      _pending ??= _id().whenComplete(() => _pending = null);
  Future<String> _id() async {
    final old = currentId;
    if (old != null) return old;
    final random = Random.secure();
    final id =
        'POS-${List.generate(
          16,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join()}';
    if (!await preferences.setString(key, id)) {
      await preferences.reload();
      throw StateError('تعذر حفظ معرف التثبيت');
    }
    return id;
  }
}
