/// Values are millimes. Reject excess precision instead of choosing a tax rule.
int millimes(double amount) {
  final scaled = amount * 1000;
  if (!scaled.isFinite ||
      amount < 0 ||
      scaled > 9007199254740991 ||
      (scaled - scaled.round()).abs() > 0.000001) {
    throw ArgumentError('قيمة مالية غير صالحة');
  }
  return scaled.round();
}

typedef PostingLine = ({int accountId, int debit, int credit});

enum TradeAccount {
  cash('POS-CASH', 'نقدية الصندوق', 'asset'),
  bank('POS-BANK', 'التحويلات المصرفية', 'asset'),
  cards('POS-CARD', 'تسوية البطاقات', 'asset'),
  clearing('POS-CLEAR', 'تسوية المدفوعات الأخرى', 'asset'),
  customers('POS-AR', 'ذمم العملاء', 'asset'),
  inventory('POS-STOCK', 'مخزون البضاعة', 'asset'),
  suppliers('POS-AP', 'ذمم الموردين', 'liability'),
  refunds('POS-REFUND', 'مبالغ مستحقة للعملاء', 'liability'),
  tax('POS-TAX', 'ضريبة المبيعات المستحقة', 'liability'),
  sales('POS-SALES', 'إيراد المبيعات', 'revenue'),
  cost('POS-COGS', 'تكلفة البضاعة المباعة', 'expense');

  const TradeAccount(this.code, this.label, this.type);
  final String code;
  final String label;
  final String type;

  static TradeAccount payment(String method) => switch (method) {
        'cash' => cash,
        'card' => cards,
        'bank_transfer' || 'cheque' => bank,
        'other' => clearing,
        _ => throw ArgumentError('طريقة دفع غير مدعومة للترحيل'),
      };
}

// Allocate from the original amount cumulatively so the final portion
// receives any remaining millimes. Quantities use six decimal places.
int allocatedMillimes(int amount, double part, double whole) {
  if (amount < 0 ||
      !whole.isFinite ||
      !part.isFinite ||
      whole <= 0 ||
      part < 0 ||
      part > whole + 0.000001) {
    throw ArgumentError('نسبة توزيع غير صالحة');
  }
  if (part == 0) return 0;
  if ((whole - part).abs() < 0.0000001) return amount;
  final denominator = BigInt.from((whole * 1000000).round());
  final numerator = BigInt.from((part * 1000000).round());
  if (denominator == BigInt.zero || numerator > denominator) {
    throw ArgumentError('دقة الكمية غير مدعومة');
  }
  return ((BigInt.from(amount) * numerator + (denominator >> 1)) ~/ denominator)
      .toInt();
}

int inventoryMillimes(double value) {
  if (!value.isFinite || value < 0 || value * 1000 > 9007199254740991) {
    throw ArgumentError('تكلفة غير صالحة');
  }
  return (value * 1000).round();
}

int proportionalUnits(int total, int share, int basis) {
  if (total < 0 || share < 0 || share > basis || (basis == 0 && total != 0)) {
    throw ArgumentError('تعذر توزيع المبلغ على البنود');
  }
  if (basis == 0) return 0;
  return ((BigInt.from(total) * BigInt.from(share) + BigInt.from(basis ~/ 2)) ~/
          BigInt.from(basis))
      .toInt();
}

int checkJournal(List<PostingLine> lines) {
  var debit = 0;
  var credit = 0;
  for (final line in lines) {
    if (line.accountId <= 0 ||
        line.debit < 0 ||
        line.credit < 0 ||
        (line.debit == 0) == (line.credit == 0)) {
      throw ArgumentError('سطر قيد غير صالح');
    }
    debit += line.debit;
    credit += line.credit;
    if (debit < 0 || credit < 0) throw ArgumentError('تجاوز حد المبلغ');
  }
  if (debit != credit ||
      debit == 0 ||
      lines.map((line) => line.accountId).toSet().length < 2) {
    throw ArgumentError('القيد غير متوازن أو غير مكتمل');
  }
  return debit;
}
