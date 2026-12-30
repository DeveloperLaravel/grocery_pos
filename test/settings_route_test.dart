import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/app/settings_page.dart';
import 'package:grocery_pos/core/settings/app_settings_controller.dart';
import 'package:grocery_pos/core/settings/app_settings_scope.dart';
import 'package:grocery_pos/core/settings/presentation/appearance_bloc.dart';
import 'package:grocery_pos/core/settings/presentation/appearance_panel.dart';

void main() {
  testWidgets(
    'Preview, cancel navigation, then save without leaving settings',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1440, 1000));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = AppSettingsController(prefs);
      final router = GoRouter(
        initialLocation: '/manage/settings',
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, _) => const Scaffold(body: Text('home-marker')),
          ),
          GoRoute(
            path: '/manage/settings',
            builder: (_, _) => const SettingsPage(),
          ),
        ],
      );
      await tester.pumpWidget(
        ListenableBuilder(
          listenable: settings,
          builder: (_, _) => MaterialApp.router(
            routerConfig: router,
            locale: Locale(settings.appearance.language),
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            builder: (_, child) =>
                AppSettingsScope(controller: settings, child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final bloc = tester
          .element(find.byType(AppearancePanel))
          .read<AppearanceBloc>();
      bloc.add(const Preview(language: 'en'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Back').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('keepEditing')));
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        '/manage/settings',
      );
      expect(bloc.state.dirty, isTrue);
      expect(bloc.state.draft.language, 'en');
      expect(settings.appearance.language, 'ar');
      bloc.add(const SaveAppearance());
      await tester.pumpAndSettle();
      expect(settings.appearance.language, 'en');
      expect(bloc.state.dirty, isFalse);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/manage/settings',
      );
      final reloaded = AppSettingsController(prefs);
      expect(reloaded.appearance.language, 'en');
      reloaded.dispose();
      await tester.pumpWidget(const SizedBox.shrink());
      router.dispose();
      settings.dispose();
    },
  );
}
