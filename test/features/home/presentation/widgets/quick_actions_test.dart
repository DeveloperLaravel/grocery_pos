import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/home/presentation/widgets/quick_actions.dart';

void main() {
  testWidgets('quick actions wrap on narrow screens and navigate on tap', (
    tester,
  ) async {
    var newSaleTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: QuickActions(
                onNewSale: () => newSaleTapped = true,
                onProducts: () {},
                onInventory: () {},
                onReports: () {},
              ),
            ),
          ),
        ),
      ),
    );

    final firstAction = tester.getTopLeft(find.text('بيع جديد'));
    final secondAction = tester.getTopLeft(find.text('المنتجات'));
    final thirdAction = tester.getTopLeft(find.text('المخزون'));

    expect(secondAction.dy, firstAction.dy);
    expect(thirdAction.dy, greaterThan(firstAction.dy));

    await tester.tap(find.text('بيع جديد'));
    expect(newSaleTapped, isTrue);
  });
}
