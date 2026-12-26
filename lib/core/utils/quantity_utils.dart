abstract final class QuantityUtils {
  static const tolerance = 0.000001;

  static double accepted(double received, double rejected) {
    if (!received.isFinite ||
        !rejected.isFinite ||
        received <= 0 ||
        rejected < 0 ||
        rejected > received) {
      throw ArgumentError('راجع الكمية المستلمة والمرفوضة');
    }
    return received - rejected;
  }

  static void checkBase(double quantity, double factor, double base) {
    if (!quantity.isFinite ||
        !factor.isFinite ||
        !base.isFinite ||
        quantity <= 0 ||
        factor <= 0 ||
        base <= 0 ||
        (quantity * factor - base).abs() > tolerance) {
      throw ArgumentError('الكمية الأساسية لا تطابق الوحدة');
    }
  }
}
