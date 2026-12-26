import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/home/presentation/widgets/quick_actions.dart';

void main() {
  testWidgets('Arabic report action calls the report handler', (tester) async {
    var calls = 0;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: Directionality(
                textDirection: TextDirection.rtl,
                child: QuickActions(
                    onNewSale: () {},
                    onProducts: () {},
                    onInventory: () {},
                    onReports: () {
                      calls++;
                    })))));
    await tester.tap(find.text('التقارير'));
    expect(calls, 1);
  });
}
