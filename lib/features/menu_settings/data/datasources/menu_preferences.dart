import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class MenuPreferences {
  final SharedPreferences prefs;
  MenuPreferences(this.prefs);
  static const _key = bool.fromEnvironment('DEVELOPER_BUILD')
      ? 'menu_order_dev_v1'
      : 'menu_order_client_v1';

  String? read() => prefs.getString(_key);
  Future<void> write(String value) async {
    try {
      if (!await prefs.setString(_key, value)) throw StateError('save');
    } catch (_) {
      await prefs.reload();
      rethrow;
    }
  }
}
