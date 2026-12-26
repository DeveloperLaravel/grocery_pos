import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/app/app.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/licensing/presentation/pages/license_activation_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'the client starts on the license page with an empty local store',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(() async {
        await resetDependencies();
        await db.close();
      });
      await configureDependencies(testDatabase: db);
      await tester.pumpWidget(const GroceryApp());
      for (
        var i = 0;
        i < 40 && find.byType(LicenseActivationPage).evaluate().isEmpty;
        i++
      ) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.byType(LicenseActivationPage), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    },
  );
}
