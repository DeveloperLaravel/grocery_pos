import 'package:grocery_pos/core/utils/checkout_totals.dart';

void main() {
  int checks = 0;
  void check(bool ok) {
    if (!ok) throw StateError('failed $checks');
    checks++;
  }

  check(readMoney('١٢٫٠٠٥') == 12005);
  check(readMoney('-1') == null && readMoney('0.0005') == null);
  for (final old in [-400, -100, 0, 200, 700, 1000, 1400]) {
    for (final paid in [0, 50, 100, 150, 250, 500, 600]) {
      for (final allowed in [true, false]) {
        final t = CheckoutTotals(
          total: 500,
          previous: old,
          limit: 1000,
          tender: paid,
          allowed: allowed,
        );
        check(t.applied + t.cash + t.due == 500);
        check(t.cash + t.change == paid);
        check(t.after == old + 500 - t.cash);
        check(
          (t.requiredExtra == 0) ==
              (t.due == 0 || (allowed && t.after <= 1000)),
        );
        check(t.due >= t.requiredExtra && t.requiredExtra >= 0);
      }
    }
  }
  check(
    CheckoutTotals(
          total: 500,
          previous: 700,
          limit: 1000,
          tender: 100,
          allowed: true,
        ).requiredExtra ==
        100,
  );
  check(
    CheckoutTotals(
          total: 250,
          previous: -100,
          limit: 1000,
          tender: 50,
          allowed: true,
        ).after ==
        100,
  );
  // ignore: avoid_print
  print('$checks checks passed');
}
