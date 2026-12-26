import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:grocery_pos/main.dart' as app;
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/app/router/app_route.dart';
import 'package:grocery_pos/core/licensing/device/device_fingerprint_service.dart';
import 'package:grocery_pos/core/licensing/clock/trusted_clock_service.dart';
import 'package:grocery_pos/core/licensing/license_guard.dart';

Future<void> main(List<String> args) async {
  if (!kDebugMode) throw StateError('Use lib/main.dart for release.');
  await app.main(args);
  await WidgetsBinding.instance.endOfFrame;
  final id = await getIt<DeviceFingerprintService>().getFingerprint();
  if (args.length == 1) {
    await File(args.single).writeAsString(id, flush: true);
    exit(0);
  }
  Future<void> check(String name, Future<bool> Function() run) async {
    try {
      final ok = await run().timeout(const Duration(seconds: 12));
      debugPrint('$name: $ok');
    } catch (error) {
      debugPrint('$name: ${error.runtimeType}');
    }
  }

  await check(
      'Device ID available',
      () async => (await getIt<DeviceFingerprintService>().getFingerprint())
          .isNotEmpty);
  await check('Clock readable', () async {
    await Future<DateTime>.sync(() => getIt<TrustedClockService>().now());
    return true;
  });
  await check(
      'License valid', () => getIt<LicenseGuard>().canUseLicensedFeatures());
  await Future<void>.delayed(const Duration(seconds: 5));
  final path = AppRouter.router.routeInformationProvider.value.uri.path;
  debugPrint('Current path: $path');
  if (args.isNotEmpty) {
    exit(path == '/home' && await getIt<LicenseGuard>().canUseLicensedFeatures()
        ? 0
        : 3);
  }
}
