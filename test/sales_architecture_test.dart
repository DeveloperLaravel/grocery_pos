import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/sales/domain/entities/checkout.dart';
import 'package:grocery_pos/features/sales/presentation/widgets/counter/catalog.dart';
import 'package:grocery_pos/features/sales/presentation/widgets/counter/payment.dart';
import 'package:grocery_pos/features/sales/presentation/widgets/counter/basket.dart';

const draft = Checkout(
  session: (id: 1, registerId: 2, terminalId: 3, storeId: 4, name: 'الرئيسي', settings: null),
  client: 1,
  people: {1: (id: 1, name: 'عميل', phone: null, currentBalance: 70.0,
    allowCredit: true, creditLimit: 100.0)},
  products: {
    1: (id: 1, name: 'حليب', baseUnit: 'لتر', salePrice: 5.0),
    2: (id: 2, name: 'قهوة', baseUnit: 'كيس', salePrice: 25.0),
  },
  codes: {'123': 2},
  stocks: {1: 2.0, 2: 6.0},
  basket: {1: 2, 2: 1},
  tender: '20',
);

Widget host(Widget body) => MaterialApp(home: Directionality(
  textDirection: TextDirection.rtl, child: Scaffold(body: body)));

void main() {
  test('review cannot be skipped on a customer account or when change is due', () {
    final quick = draft.copyWith(client: null, tender: '35', confirmBeforeSale: false);
    expect(quick.issue, isNull);
    expect(quick.needsReview, isFalse);
    expect(quick.copyWith(confirmBeforeSale: true).needsReview, isTrue);
    expect(quick.copyWith(client: 1).needsReview, isTrue);
    expect(quick.copyWith(tender: '50').needsReview, isTrue);
    expect(draft.copyWith(confirmBeforeSale: false).needsReview, isTrue);
    expect(draft.canAdd(1), isFalse);
    expect(draft.available(1), 0);
    expect(draft.itemCount, 3);
    expect(() => draft.change(999, 1), throwsStateError);
  });

  testWidgets('barcode can filter without adding on Enter', (tester) async {
    int? added;
    await tester.pumpWidget(host(CounterGrid(
      draft: draft.copyWith(autoSearchBarcode: false),
      visuals: const {}, add: (id, _) => added = id,
    )));
    await tester.enterText(find.byType(TextField), '123');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(added, isNull);
    await tester.tap(find.text('قهوة'));
    expect(added, 2);
  });
  test('cash, credit and inventory rules stay in Checkout', () {
    expect(draft.lineTotal(1), 10000);
    expect(draft.total, 35000);
    expect(draft.calc.due, 15000);
    expect(draft.calc.after, 85000);
    expect(draft.calc.warning, isTrue);
    expect(draft.issue, isNull);
    expect(draft.copyWith(tender: '0').issue, isNotNull);
    expect(draft.copyWith(tender: '50').calc.change, 15000);
    expect(draft.copyWith(client: null).issue, isNotNull);
    expect(() => draft.change(1, 1), throwsStateError);
    expect(draft.change(1, -2).basket.containsKey(1), isFalse);
  });

  testWidgets('payment changes from credit to change', (tester) async {
    await tester.pumpWidget(host(const SingleChildScrollView(child: PaymentSummary(draft))));
    await tester.pumpAndSettle();
    expect(find.text('سقف الدين'), findsOneWidget);
    expect(find.text('الباقي للزبون'), findsNothing);
    await tester.pumpWidget(host(SingleChildScrollView(
      child: PaymentSummary(draft.copyWith(tender: '50')))));
    await tester.pumpAndSettle();
    expect(find.text('سقف الدين'), findsNothing);
    expect(find.text('الباقي للزبون'), findsOneWidget);
    expect(find.text('15.000 د.ل'), findsOneWidget);
  });

  for (final width in [360.0, 768.0, 1366.0]) {
    testWidgets('product filter, barcode and basket at $width', (tester) async {
      await tester.binding.setSurfaceSize(Size(width, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      int? added;
      await tester.pumpWidget(host(CounterGrid(
        draft: draft, add: (id, _) => added = id,
        visuals: const {
          1: (category: 'ألبان', image: null),
          2: (category: 'مشروبات', image: null),
        },
      )));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ألبان'));
      await tester.pumpAndSettle();
      expect(find.text('قهوة'), findsNothing);
      await tester.enterText(find.byType(TextField), '123');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(added, 2);
      await tester.pumpWidget(host(SingleChildScrollView(child: BasketLines(
        draft: draft, visuals: const {}, change: (_, delta) {},
      ))));
      expect(find.text('10.000 د.ل'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
