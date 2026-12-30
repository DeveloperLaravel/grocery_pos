import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:grocery_pos/app/appearance_exit_dialog.dart';
import 'package:grocery_pos/app/navigation/sections.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import 'package:grocery_pos/core/widgets/store_sidebar.dart';

void main() {
  test('All section, tab and help labels have English translations', () {
    for (final section in sections) {
      expect(storeEnglishLabel(section.title), isNot(section.title));
      for (final item in section.items) {
        expect(storeEnglishLabel(item.name), isNot(item.name));
        expect(storeEnglishLabel(item.tip), isNot(item.tip));
      }
    }
  });
  for (final ar in [true, false]) {
    testWidgets('Keep editing or discard only dismisses dialog, ar=$ar', (
      tester,
    ) async {
      bool? decision;
      await tester.pumpWidget(
        MaterialApp(
          home: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () async {
                    decision = await confirmAppearanceExit(context, arabic: ar);
                  },
                  child: const Text('edit'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('edit'));
      await tester.pumpAndSettle();
      final keep = find.byKey(const ValueKey('keepEditing'));
      expect(find.text(ar ? 'متابعة التعديل' : 'Keep editing'), findsOneWidget);
      final click = tester.widget<TextButton>(keep).onPressed!;
      click();
      click();
      await tester.pumpAndSettle();
      expect(decision, isFalse);
      expect(find.text('edit'), findsOneWidget);
      await tester.tap(find.text('edit'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('discardChanges')));
      await tester.pumpAndSettle();
      expect(decision, isTrue);
      expect(find.text('edit'), findsOneWidget);
    });
  }
  testWidgets('Changing locale updates sidebar and inherited direction', (
    tester,
  ) async {
    for (final lang in ['ar', 'en', 'ar']) {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(lang),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: StoreSidebar(current: sections.first)),
        ),
      );
      await tester.pumpAndSettle();
      final title = find.text(lang == 'ar' ? 'الرئيسية' : 'Home');
      expect(title, findsOneWidget);
      expect(
        Directionality.of(tester.element(title)),
        lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      );
    }
  });
}
