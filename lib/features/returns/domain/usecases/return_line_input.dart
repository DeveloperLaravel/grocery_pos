import '../../../../core/utils/return_plan.dart';

extension ReturnLineInput on ReturnLinePlan {
  double? parseQuantity(String raw) =>
      double.tryParse(raw.trim().replaceAll('٫', '.').replaceAll(',', '.'));
  String? quantityError(String raw) {
    final q = parseQuantity(raw);
    if (q == null || !q.isFinite) return 'أدخل رقماً';
    try {
      quote(q);
      return null;
    } on StateError catch (e) {
      return e.message;
    } on ArgumentError {
      return 'راجع دقة الكمية';
    }
  }

  double? step(double current, int delta) {
    final next = current + delta;
    return next > 0 && next <= available ? next : null;
  }

  ReturnChoice selectQuantity(double quantity, ReturnChoice? previous) =>
      (quantity: quantity, disposition: previous?.disposition ?? 'inspection');
  double lineValue(ReturnChoice pick) => quote(pick.quantity).total / 1000;
}
