import 'sale_posting.dart';

typedef ReturnChoice = ({double quantity, String disposition});
typedef ReturnAmounts = ({int subtotal, int discount, int tax, int total});
typedef InvoiceOption = ({String number, int total});

class ReturnLinePlan {
  const ReturnLinePlan({
    required this.id,
    required this.name,
    required this.unit,
    required this.factor,
    required this.sold,
    required this.previousBase,
    required this.price,
    required this.net,
    required this.tax,
    required this.previousNet,
    required this.previousTax,
    required this.pieces,
  });
  final int id, net, tax, previousNet, previousTax;
  final String name, unit;
  final double sold, previousBase, price, factor;
  final bool pieces;
  double get available =>
      ((sold * factor - previousBase) / factor * 1000000).round() / 1000000;

  ReturnAmounts quote(double quantity) {
    if (!quantity.isFinite ||
        quantity <= 0 ||
        quantity > available ||
        (pieces && quantity != quantity.roundToDouble())) {
      throw StateError('راجع الكمية المتاحة ووحدة البيع');
    }
    final after = previousBase + quantity * factor;
    final total = allocatedMillimes(net, after, sold * factor) - previousNet;
    final vat = allocatedMillimes(tax, after, sold * factor) - previousTax;
    final int gross;
    try {
      gross = millimes(price * quantity);
    } on ArgumentError {
      throw StateError('اختر كمية بقيمة دقيقة حتى ثلاثة أرقام عشرية');
    }
    final discount = gross + vat - total;
    if (vat < 0 || total < vat || discount < 0 || discount > gross) {
      throw StateError('تعذر توزيع خصم أو ضريبة البند لهذه الكمية');
    }
    return (subtotal: gross, discount: discount, tax: vat, total: total);
  }
}

class ReturnPlan {
  ReturnPlan(this.invoice, this.due, List<ReturnLinePlan> items)
    : lines = List.unmodifiable(items);
  final String invoice;
  final int due;
  final List<ReturnLinePlan> lines;
  ({int total, int offset, int refund}) summary(
    Map<int, ReturnChoice> choices,
  ) {
    var total = 0;
    var count = 0;
    for (final line in lines) {
      final choice = choices[line.id];
      if (choice == null) continue;
      if (!const {
        'inspection',
        'restock',
        'damaged',
      }.contains(choice.disposition)) {
        throw StateError('حدد حالة المنتج');
      }
      total += line.quote(choice.quantity).total;
      count++;
    }
    if (count != choices.length) {
      throw StateError('تغيرت بنود الفاتورة، أعد تحميلها');
    }
    final offset = total < due ? total : due;
    return (total: total, offset: offset, refund: total - offset);
  }
}
