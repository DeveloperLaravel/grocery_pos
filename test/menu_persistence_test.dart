import 'package:grocery_pos/core/settings/presentation/appearance_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/core/settings/app_settings_controller.dart';
import 'package:grocery_pos/features/menu_settings/data/datasources/menu_preferences.dart';
import 'package:grocery_pos/features/menu_settings/data/repositories/menu_repository_impl.dart';
import 'package:grocery_pos/features/menu_settings/domain/usecases/arrange_menu.dart';
import 'package:grocery_pos/app/navigation/menu_order.dart';

void main() {
  test(
    'settings autosave completes before navigation and survives restart',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = AppSettingsController(prefs);
      addTearDown(settings.dispose);
      final bloc = AppearanceBloc(settings, autoSave: true);
      addTearDown(bloc.close);
      bloc.add(const Preview(language: 'en', mode: ThemeMode.dark));
      expect(await bloc.flush(), isTrue);
      expect(bloc.state.dirty, isFalse);
      await prefs.reload();
      final restored = AppSettingsController(prefs);
      addTearDown(restored.dispose);
      expect(restored.appearance.language, 'en');
      expect(restored.themeMode, ThemeMode.dark);
    },
  );
  test('menu, search and routes use the same permissions', () {
    final session = StaffSession()..set(2, 1, false, ['pos']);
    getIt.registerSingleton<StaffSession>(session);
    addTearDown(() => getIt.unregister<StaffSession>());
    final paths = visibleMenu(
      MenuOrder.defaults,
    ).groups.expand((g) => g.items).map((i) => i.path);
    expect(paths, containsAll(['/pos', '/home']));
    expect(paths, everyElement(predicate<String>(session.allows)));
    expect(paths, isNot(contains('/manage/settings')));
    session.clear();
    expect(visibleMenu(MenuOrder.defaults).groups, isEmpty);
  });
  test('restore legacy order, persist drag and preserve dark theme', () async {
    final legacy = MenuOrder.defaults.move(0, 0, 2)!;
    const key = bool.fromEnvironment('DEVELOPER_BUILD')
        ? 'menu_order_dev_v1'
        : 'menu_order_client_v1';
    SharedPreferences.setMockInitialValues({key: legacy.encode()});
    final prefs = await SharedPreferences.getInstance();
    MenuCubit open() =>
        MenuCubit(ArrangeMenu(MenuRepositoryImpl(MenuPreferences(prefs))));
    final cubit = open();
    addTearDown(cubit.close);
    expect(cubit.state.order.encode(), legacy.encode());
    await cubit.move(2, 0, 2, shortcutKeys.toSet());
    expect(cubit.state.order.shortcuts[1], shortcutKeys.first);
    final settings = AppSettingsController(prefs);
    addTearDown(settings.dispose);
    await settings.setThemeMode(ThemeMode.dark);
    await prefs.reload();
    final restored = open();
    addTearDown(restored.close);
    expect(restored.state.order.encode(), cubit.state.order.encode());
    final reopened = AppSettingsController(prefs);
    addTearDown(reopened.dispose);
    expect(reopened.themeMode, ThemeMode.dark);
    await restored.reset();
    expect(restored.state.order.encode(), MenuOrder.defaults.encode());
  });
}
