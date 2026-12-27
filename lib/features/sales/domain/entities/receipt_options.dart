import 'dart:convert';

import '../../../pos/settings/domain/entities/pos_settings.dart';

class ReceiptOptions {
  final String format, symbol, code;
  final bool logo, barcode;
  const ReceiptOptions({
    this.format = 'thermal80',
    this.symbol = 'د.ل',
    this.code = 'LYD',
    this.logo = true,
    this.barcode = true,
  });

  factory ReceiptOptions.fromSettings(PosSetting? s) => s == null
      ? const ReceiptOptions()
      : ReceiptOptions(
          format: s.receiptFormat,
          symbol: s.currencySymbol,
          code: s.currencyCode,
          logo: s.showLogo,
          barcode: s.showBarcode,
        );

  static bool autoPrint(PosSetting? s, double remaining) =>
      (s?.autoPrintReceipt ?? true) &&
      (!(s?.printAfterPayment ?? true) || remaining == 0);

  static const _prefix = 'POS_PRINT_V1 ';
  String get snapshot =>
      _prefix + jsonEncode([format, symbol, code, logo, barcode]);

  static bool hasSnapshot(String? note) =>
      note?.startsWith('POS_ACCOUNT\n$_prefix') ?? false;

  factory ReceiptOptions.read(String? note) {
    if (hasSnapshot(note)) {
      try {
        final data = jsonDecode(note!.split('\n')[1].substring(_prefix.length));
        if (data is List &&
            data.length == 5 &&
            data[0] is String &&
            data[1] is String &&
            data[2] is String &&
            data[3] is bool &&
            data[4] is bool) {
          return ReceiptOptions(
            format: data[0] as String,
            symbol: data[1] as String,
            code: data[2] as String,
            logo: data[3] as bool,
            barcode: data[4] as bool,
          );
        }
      } on FormatException {
        // Older invoices remain printable.
      }
    }
    return const ReceiptOptions(logo: false, barcode: false);
  }
}
