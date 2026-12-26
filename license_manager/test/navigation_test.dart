import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:license_manager/app/router/sections.dart';
import 'package:license_manager/features/dashboard/manager.dart';
import 'package:license_manager/history.dart';
import 'package:license_manager/manager_bloc.dart';

void main() {
  testWidgets('Arabic desktop routes and opt-in developer permissions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final dir = Directory.systemTemp.createTempSync('issuer-widget-');
    final bloc = (await tester.runAsync(
      () async => ManagerBloc(History(File('${dir.path}/temp.sqlite'))),
    ))!;
    addTearDown(() async {
      await bloc.close();
      dir.deleteSync(recursive: true);
    });
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: BlocProvider.value(
          value: bloc,
          child: Manager(dir: dir),
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (final page in Section.values) {
      await tester.tap(find.byTooltip(page.title).first);
      await tester.pumpAndSettle();
      expect(find.text(page.title), findsAtLeastNWidgets(2));
      if (page == Section.developer) {
        final choices = tester.widgetList<CheckboxListTile>(
          find.byType(CheckboxListTile),
        );
        expect(choices.where((w) => w.value == true), hasLength(1));
        expect(choices.first.onChanged, isNull);
      }
      expect(tester.takeException(), isNull);
    }
  });
}
