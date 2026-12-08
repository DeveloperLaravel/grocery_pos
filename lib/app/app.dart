
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/settings/app_settings_controller.dart';
import '../core/settings/app_settings_scope.dart';
import 'di/injection.dart';
import 'router/app_route.dart';
import 'theme/app_theme.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = getIt<AppSettingsController>();

    return ListenableBuilder(
      listenable: settings,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,

          title: 'نقطة البيع',

          // Localization
          locale: const Locale('ar'),
          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          // Theme
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,

          // Router
          routerConfig: AppRouter.router,

          builder: (context, child) {
            return AppSettingsScope(
              controller: settings,
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
