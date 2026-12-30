import 'package:flutter/material.dart';
import 'package:grocery_pos/features/pos/settings/domain/entities/pos_settings.dart';
import 'package:grocery_pos/features/pos/settings/presentation/bloc/print_target_bloc.dart';
import 'package:grocery_pos/features/pos/settings/presentation/widgets/print_target_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/pos/terminals/domain/entities/pos_terminal.dart';
import 'package:grocery_pos/features/pos/settings/domain/usecases/resolve_print_target.dart';
import 'package:grocery_pos/features/pos/settings/domain/usecases/prepare_pos_settings.dart';
import 'package:grocery_pos/features/system/synchronization/domain/repositories/device_preferences.dart';
import 'package:grocery_pos/features/system/synchronization/domain/usecases/manage_device_options.dart';
import 'package:grocery_pos/features/system/synchronization/presentation/bloc/device_options_bloc.dart';

class _Preferences implements DevicePreferences {
  bool compact = false;
  @override
  Future<DeviceInfo> info() async => (version: '1', build: '2');
  @override
  Future<void> setCompact(bool value) async {
    compact = value;
  }

  @override
  Future<void> setPhotos(bool value) async {
    throw StateError('write failed');
  }
}

void main() {
  PosTerminal terminal(
    int id,
    String key, {
    bool active = true,
    int store = 2,
  }) => PosTerminal(
    id: id,
    storeId: store,
    deviceId: key,
    name: 'POS',
    terminalCode: 'T$id',
    isActive: active,
    createdAt: DateTime.utc(2026),
  );
  test('exact active device only', () {
    final one = terminal(1, 'abc');
    final result = ResolvePrintTarget.select([
      one,
      terminal(2, 'xyz'),
      terminal(3, 'abc', active: false),
      terminal(4, 'abc', store: 0),
    ], 'abc');
    expect(result.current, one);
    expect(result.choices.length, 2);
  });
  test('unknown, missing or duplicate device needs explicit selection', () {
    final one = terminal(1, 'a');
    expect(ResolvePrintTarget.select([one], 'b').current, isNull);
    expect(ResolvePrintTarget.select([one], null).current, isNull);
    expect(
      ResolvePrintTarget.select([one, terminal(2, 'a')], 'a').current,
      isNull,
    );
    expect(ResolvePrintTarget.select([], 'a').choices, isEmpty);
  });
  test('discount limits, saved identity and store isolation', () {
    final old = PreparePosSettings.defaults(1, 2).copyWith(id: 4);
    final draft = PreparePosSettings.defaults(1, 2).copyWith(showLogo: false);
    final prepare = PreparePosSettings.fromForm;
    for (final d in ['0', '100', '-1', '101', 'NaN', 'Infinity', '']) {
      PosSetting build() => prepare(
        draft: draft,
        saved: old,
        terminalId: 1,
        storeId: 2,
        discount: d,
        currency: ' LYD ',
        symbol: ' د.ل ',
      );
      if (d == '0' || d == '100') {
        final row = build();
        expect(
          (row.id, row.createdAt, row.showLogo, row.currencyCode),
          (4, old.createdAt, false, 'LYD'),
        );
      } else {
        expect(build, throwsFormatException);
      }
    }
    expect(
      () => prepare(
        draft: draft,
        saved: old,
        terminalId: 1,
        storeId: 3,
        discount: '10',
        currency: 'LYD',
        symbol: 'د.ل',
      ),
      throwsFormatException,
    );
  });
  test('preference errors do not prevent later saves', () async {
    final prefs = _Preferences();
    final bloc = DeviceOptionsBloc(ManageDeviceOptions(prefs));
    addTearDown(bloc.close);
    final failed = bloc.stream.firstWhere((s) => s == SaveOptionStatus.failed);
    bloc.add((option: DisplayOption.photos, value: true));
    await failed;
    final saved = bloc.stream.firstWhere((s) => s == SaveOptionStatus.idle);
    bloc.add((option: DisplayOption.compact, value: true));
    await saved;
    expect(prefs.compact, isTrue);
  });

  testWidgets('picker returns the selected active terminal', (tester) async {
    final target = terminal(9, 'manual');
    PosTerminal? selected;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrintTargetDialog(
            state: TargetsReady(ResolvePrintTarget.select([target], null)),
            onSelect: (value) => selected = value,
          ),
        ),
      ),
    );
    await tester.tap(find.byType(ListTile));
    await tester.pump();
    expect(selected, target);
    expect(tester.takeException(), isNull);
  });
}
