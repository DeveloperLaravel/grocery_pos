import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/utils/sale_posting.dart';

void main() {
  test('LYD precision', () {
    expect(millimes(0.1 + 0.2), 300);
    for (final value in [-0.001, 0.0001, double.nan, double.infinity]) {
      expect(() => millimes(value), throwsArgumentError);
    }
  });
  test('balanced journal only', () {
    const debit = (accountId: 1, debit: 1234, credit: 0);
    expect(checkJournal([debit, (accountId: 2, debit: 0, credit: 1234)]), 1234);
    expect(() => checkJournal([debit]), throwsArgumentError);
  });
}
