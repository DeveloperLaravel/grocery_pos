import '../features/backup/backup.dart' show RestoreSession, RestoreBarrier;
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/settings/app_settings_controller.dart';
import '../core/settings/app_settings_scope.dart';
import 'di/injection.dart';
import 'router/app_route.dart';
import 'theme/app_theme.dart';

class GroceryApp extends StatefulWidget {
  const GroceryApp({super.key});

  @override
  State<GroceryApp> createState() => _GroceryAppState();
}

class _GroceryAppState extends State<GroceryApp> with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleCheck();
  }

  void _scheduleCheck() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _check());
  }

  void _check() {
    if (getIt<RestoreSession>().locked) return;
    final router = AppRouter.router;
    final path = router.routeInformationProvider.value.uri.path;
    if (path != '/license/activate' && path != '/license/status') {
      router.refresh();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _check();
      _scheduleCheck();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = getIt<AppSettingsController>();

    return ListenableBuilder(
      listenable: settings,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,

          title: settings.appearance.language == 'en'
              ? 'Point of sale'
              : 'نقطة البيع',

          // Localization
          locale: Locale(settings.appearance.language),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          // Theme
          theme: settings.applyDensity(AppTheme.tinted(
            settings.appearance.accent.ink,
            Brightness.light,
          )),
          darkTheme: settings.applyDensity(AppTheme.tinted(
            settings.appearance.accent.ink,
            Brightness.dark,
          )),
          themeMode: settings.themeMode,
          themeAnimationDuration:
              settings.counterMotion && !MediaQuery.disableAnimationsOf(context)
              ? const Duration(milliseconds: 220)
              : Duration.zero,

          // Router
          routerConfig: AppRouter.router,

          builder: (context, child) {
            return AppSettingsScope(
              controller: settings,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  boldText: settings.boldText || MediaQuery.boldTextOf(context),
                  textScaler: settings.textPercent == 100
                      ? MediaQuery.textScalerOf(context)
                      : _DisplayScale(MediaQuery.textScalerOf(context),
                          settings.textPercent / 100),
                  disableAnimations:
                      !settings.counterMotion ||
                      MediaQuery.disableAnimationsOf(context),
                ),
                child: RestoreBarrier(
                  session: getIt<RestoreSession>(),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}


class _DisplayScale extends TextScaler {
  const _DisplayScale(this.system, this.factor);
  final TextScaler system;
  final double factor;
  @override
  double scale(double fontSize) => system.scale(fontSize) * factor;
  @override
  double get textScaleFactor => scale(14) / 14;
  @override
  bool operator ==(Object other) => other is _DisplayScale &&
      other.system == system && other.factor == factor;
  @override
  int get hashCode => Object.hash(system, factor);
}
