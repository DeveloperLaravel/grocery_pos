import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/settings/app_settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('display preferences survive reopening and reset together', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = AppSettingsController(prefs);
    await controller.setCounterPhotos(false);
    await controller.setCounterMotion(false);
    await controller.setCompactMode(true);
    final reopened = AppSettingsController(prefs);
    expect(reopened.counterPhotos, isFalse);
    expect(reopened.counterMotion, isFalse);
    expect(reopened.compactMode, isTrue);
    await reopened.resetDefaults();
    expect(reopened.counterPhotos, isTrue);
    expect(reopened.counterMotion, isTrue);
    expect(reopened.compactMode, isFalse);
    controller.dispose();
    reopened.dispose();
  });
}
