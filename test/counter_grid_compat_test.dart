import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/sales/domain/entities/checkout.dart';
import 'package:grocery_pos/features/sales/presentation/widgets/counter/catalog.dart';

void main() {
  const draft = Checkout(
    session: (
      id: 1,
      registerId: 1,
      terminalId: 1,
      storeId: 1,
      name: 'Shop',
      settings: null,
    ),
    people: {},
    products: {1: (id: 1, name: 'Milk', baseUnit: 'pc', salePrice: 5.0)},
    codes: {'001': 1},
    stocks: {1: 5.0},
  );
  for (final modern in [false, true]) {
    testWidgets('CounterGrid submits once with onScan = $modern', (
      tester,
    ) async {
      final added = <int>[];
      final scans = <String>[];
      void add(int id, BuildContext? origin) => added.add(id);
      final grid = modern
          ? CounterGrid(
              draft: draft,
              visuals: const {},
              add: add,
              onScan: scans.add,
            )
          : CounterGrid(draft: draft, visuals: const {}, add: add);
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: grid)));
      for (var i = 0; i < 2; i++) {
        await tester.enterText(find.byType(TextField), '001');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
      }
      expect(added, modern ? <int>[] : [1, 1]);
      expect(scans, modern ? ['001', '001'] : <String>[]);
    });
  }
}
