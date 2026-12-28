import 'package:grocery_pos/core/utils/checkout_totals.dart';

class ShiftInput {
  final String cashier, amount, note;
  const ShiftInput({
    required this.cashier,
    required this.amount,
    required this.note,
  });

  static int? employee(String input) {
    var value = input.trim();
    for (var i = 0; i < 10; i++) {
      value = value.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i');
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) return null;
    final id = int.tryParse(value);
    return id != null && id > 0 ? id : null;
  }

  static bool validMoney(String input, {required bool optional}) =>
      (optional && input.trim().isEmpty) || readMoney(input) != null;
  String? get memo => note.trim().isEmpty ? null : note.trim();
  double? get cash {
    final units = readMoney(amount);
    return units == null ? null : units / 1000;
  }
}
