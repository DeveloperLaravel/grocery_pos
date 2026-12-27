import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import 'package:grocery_pos/core/utils/sale_posting.dart' show millimes;
part 'checkout.freezed.dart';

typedef Buyer = ({
  int id,
  String name,
  String? phone,
  double currentBalance,
  bool allowCredit,
  double creditLimit,
});
typedef CounterItem = ({
  int id,
  String name,
  String baseUnit,
  double salePrice,
});
typedef RegisterRules = ({
  bool allowCreditSales,
  bool allowDiscount,
  double maxDiscountPercent,
  bool requireCustomer,
  bool allowMixedPayments,
});
typedef CheckoutSession = ({
  int id,
  int registerId,
  int terminalId,
  int storeId,
  String name,
  RegisterRules? settings,
});

@freezed
abstract class Checkout with _$Checkout {
  const Checkout._();
  const factory Checkout({
    required CheckoutSession session,
    required Map<int, Buyer> people,
    required Map<int, CounterItem> products,
    required Map<String, int> codes,
    required Map<int, double> stocks,
    @Default({}) Map<int, int> basket,
    int? client,
    @Default('0') String discount,
    @Default('0') String tax,
    @Default('') String tender,
    @Default(true) bool confirmBeforeSale,
    @Default(true) bool autoSearchBarcode,
  }) = _Checkout;
  RegisterRules? get settings => session.settings;
  int lineTotal(int id) => millimes(products[id]!.salePrice) * basket[id]!;
  int get itemCount => basket.values.fold<int>(0, (sum, qty) => sum + qty);
  double available(int id) => (stocks[id] ?? 0) - (basket[id] ?? 0);
  bool canAdd(int id) => products.containsKey(id) && available(id) >= 1;
  bool get hasValidAmounts => readMoney(discount) != null &&
      readMoney(tax) != null && readMoney(tender) != null;
  bool get needsReview => confirmBeforeSale || client != null ||
      calc.due != 0 || calc.change != 0 || readMoney(discount) != 0 ||
      readMoney(tax) != 0;
  Checkout change(int id, int delta) {
    if (!products.containsKey(id)) throw StateError('المنتج غير متاح');
    final n = (basket[id] ?? 0) + delta;
    if (n > (stocks[id] ?? 0)) {
      throw StateError('الكمية تتجاوز المتاح في المخزن');
    }
    final items = Map<int, int>.of(basket);
    if (n <= 0) {
      items.remove(id);
    } else {
      items[id] = n;
    }
    return copyWith(basket: items);
  }

  Buyer? get buyer => people[client];
  int get gross => basket.entries.fold<int>(
    0,
    (s, e) => s + millimes(products[e.key]!.salePrice) * e.value,
  );
  int get total => gross - (readMoney(discount) ?? 0) + (readMoney(tax) ?? 0);
  CheckoutTotals get calc => CheckoutTotals(
    total: total < 0 ? 0 : total,
    previous: ((buyer?.currentBalance ?? 0) * 1000).round(),
    limit: millimes(buyer?.creditLimit ?? 0),
    tender: readMoney(tender) ?? 0,
    allowed:
        (buyer?.allowCredit ?? false) && (settings?.allowCreditSales ?? true),
  );

  String? get issue {
    final t = calc;
    if (client != null && buyer == null) return 'راجع حساب العميل';
    if (basket.isEmpty) return 'أضف منتجًا أولًا';
    if (!hasValidAmounts) {
      return 'أدخل مبالغ صحيحة حتى ثلاث خانات عشرية';
    }
    if (total <= 0 || readMoney(discount)! > gross) {
      return 'راجع الإجمالي والخصم';
    }
    if (readMoney(discount)! > 0 &&
        (!(settings?.allowDiscount ?? true) ||
            readMoney(discount)! * 100 >
                gross * (settings?.maxDiscountPercent ?? 100))) {
      return 'تجاوزت الخصم المسموح';
    }
    if (buyer == null && ((settings?.requireCustomer ?? false) || t.due > 0)) {
      return 'اختر عميلًا أو سدّد كامل المبلغ إذا كان البيع المباشر مسموحًا';
    }
    if (t.applied > 0 && t.cash > 0 && settings?.allowMixedPayments == false) {
      return 'الجهاز لا يسمح بدمج الرصيد مع النقد';
    }
    if (t.requiredExtra > 0) {
      return 'يلزم دفع ${moneyText(t.requiredExtra)} د.ل إضافية لإتمام البيع';
    }
    return null;
  }
}
