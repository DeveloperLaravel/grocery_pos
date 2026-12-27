import 'dart:math' as math;

int? readMoney(String input) {
  var s = input.trim().replaceAll('٫', '.');
  for (var i = 0; i < 10; i++) {
    s = s.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i');
  }
  if (!RegExp(r'^\d{1,10}(\.\d{1,3})?$').hasMatch(s)) return null;
  final parts = s.split('.');
  return int.parse(parts.first) * 1000 +
      (parts.length == 2 ? int.parse(parts.last.padRight(3, '0')) : 0);
}

String moneyText(int n) =>
    '${n < 0 ? "-" : ""}${n.abs() ~/ 1000}.${(n.abs() % 1000).toString().padLeft(3, "0")}';
String balanceText(int n) =>
    n < 0 ? 'له ${moneyText(-n)}' : 'عليه ${moneyText(n)}';

class CheckoutTotals {
  final int total, previous, limit, tender;
  final bool allowed;
  CheckoutTotals({
    required this.total,
    required this.previous,
    required this.limit,
    required this.tender,
    required this.allowed,
  });
  int get applied => math.min(total, math.max(0, -previous));
  int get payable => total - applied;
  int get cash => math.min(payable, tender);
  int get change => tender - cash;
  int get due => payable - cash;
  int get after => previous + applied + due;
  int get available => allowed ? math.max(0, limit - math.max(0, after)) : 0;
  int get requiredExtra =>
      math.min(due, math.max(0, after - (allowed ? limit : 0)));
  bool get warning => allowed && limit > 0 && after * 5 >= limit * 4;
}
