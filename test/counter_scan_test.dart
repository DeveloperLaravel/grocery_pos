import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_pos/features/sales/data/models/barcode_index.dart';
import 'package:grocery_pos/features/sales/domain/entities/checkout.dart';
import 'package:grocery_pos/features/sales/domain/repositories/checkout_repository.dart';
import 'package:grocery_pos/features/sales/domain/usecases/counter_checkout.dart';
import 'package:grocery_pos/features/sales/presentation/bloc/checkout_bloc.dart';
import 'package:grocery_pos/features/sales/presentation/bloc/checkout_models.dart';
import 'package:grocery_pos/features/sales/presentation/widgets/counter/scan_input.dart';

class MemoryCounter implements CheckoutRepository {
  @override
  Future<Map<int, Buyer>> customers() async => {};
  @override
  Future<int> post(Checkout draft) => throw UnsupportedError('No writes');
  @override
  Future<Checkout> load(int shiftId) async => const Checkout(
    session: (
      id: 1,
      registerId: 1,
      terminalId: 1,
      storeId: 1,
      name: 'Test',
      settings: null,
    ),
    people: {},
    products: {
      1: (id: 1, name: 'Water', baseUnit: 'pc', salePrice: 1.0),
      -2: (id: -2, name: 'Water', baseUnit: 'pack', salePrice: 5.0),
      3: (id: 3, name: 'Rice', baseUnit: 'kg', salePrice: 4.0),
    },
    codes: {'001': 1, '002': -2, '003': 3},
    stocks: {1: 8.0, 3: 2.0},
    packs: {
      -2: (product: 1, unit: 2, factor: 6.0, decimal: false, preferred: false),
      3: (product: 3, unit: 3, factor: 1.0, decimal: true, preferred: true),
    },
  );
}

void main() {
  test('Conflicting barcodes never select a unit', () {
    final index = BarcodeIndex()
      ..include(' 001 ', 1)
      ..include('001', -2)
      ..include('001', 1)
      ..include('002', 3);
    expect(index.snapshot, {'002': 3});
  });
  test('Repeated codes, alternate units, stock, tax and change', () async {
    final use = CounterCheckout(MemoryCounter());
    final start = await use.start(1);
    expect(
      () => use.resolveBarcode(start.copyWith(autoSearchBarcode: false), '001'),
      throwsStateError,
    );
    final draft = start.change(1, 2).change(-2, 1);
    expect(draft.productCount, 1);
    expect(draft.itemCount, 3);
    expect(draft.gross, 7000);
    expect(() => use.resolveBarcode(draft, '001'), throwsStateError);
    expect(
      draft.copyWith(tender: '10', discount: '1', tax: '0.500').calc.change,
      3500,
    );
    expect(draft.change(-2, -1).gross, 2000);
  });
  test('Scan queue reports accepted lines only', () async {
    final bloc = CheckoutBloc(CounterCheckout(MemoryCounter()));
    addTearDown(bloc.close);
    final results = <ScanFeedback>[];
    final sub = bloc.scans.listen(results.add);
    addTearDown(sub.cancel);
    final loaded = bloc.stream.firstWhere((s) => s.draft != null);
    bloc.add(const CheckoutEvent.load(1));
    await loaded;
    final failed = bloc.stream.firstWhere((s) => s.error != null);
    bloc
      ..add(const ScanBarcode('001'))
      ..add(const ScanBarcode('001'))
      ..add(const ScanBarcode('unknown'));
    expect((await failed).draft!.basket, {1: 2});
    final ask = bloc.scans.firstWhere((e) => e.askQuantity);
    bloc.add(const ScanBarcode('003'));
    expect((await ask).id, 3);
    expect(bloc.state.draft!.basket.containsKey(3), false);
    final done = bloc.scans.firstWhere((e) => !e.askQuantity);
    bloc.add(const ScanBarcode('003', quantity: 0.5));
    await done;
    expect(bloc.state.draft!.total, 4000);
    expect(bloc.state.draft!.pieceCount, 2);
    expect(bloc.state.draft!.weightedTotals, {'kg': 0.5});
    expect(results.where((e) => !e.askQuantity).length, 3);
  });
  testWidgets('Scanner works away from search and guards payment', (
    tester,
  ) async {
    final received = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ScanInput(
            enabled: true,
            onScan: received.add,
            child: const TextField(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> scan() async {
      await tester.sendKeyEvent(LogicalKeyboardKey.digit1, character: '1');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    }

    await scan();
    expect(received, ['1']);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.digit1, character: '1');
    await tester.sendKeyEvent(LogicalKeyboardKey.f8);
    await scan();
    expect(received, ['1', '1']);
    await tester.pumpWidget(const SizedBox());
    await scan();
    expect(received.length, 2);
  });
}
