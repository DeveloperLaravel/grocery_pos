import 'features/developer/domain/repositories/developer.dart';
import 'dart:io';
import 'features/licensing/domain/usecases/import_license.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';

import 'package:grocery_pos/app/app.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:intl/intl.dart';

Future<void> main([List<String> args = const []]) async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SplashPage());
  await WidgetsBinding.instance.endOfFrame;
  await initializeDateFormatting('ar', null);
  Intl.defaultLocale = 'ar';
  await configureDependencies();
  const developer = bool.fromEnvironment('DEVELOPER_BUILD');
  if (args.length == 2 &&
      args.first ==
          (developer ? '--activate-developer' : '--activate-license')) {
    try {
      final file = File(args.last);
      if (await file.length() > (developer ? 16384 : 262144)) {
        throw const FormatException();
      }
      if (developer) {
        final license = await getIt<DeveloperGuard>().activate(
          await file.readAsString(),
        );
        if (license == null) throw const FormatException();
      } else {
        await getIt<ImportLicenseFile>()(await file.readAsBytes());
      }
    } catch (_) {
      runApp(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () => runApp(const GroceryApp()),
                child: const Text('تعذر استيراد الترخيص. متابعة إلى البرنامج'),
              ),
            ),
          ),
        ),
      );
      return;
    }
  }
  runApp(const GroceryApp());
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(child: CircularProgressIndicator(color: Color(0xff087f5b))),
    ),
  );
}
