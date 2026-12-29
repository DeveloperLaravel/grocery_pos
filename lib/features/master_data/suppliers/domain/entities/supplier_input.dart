abstract final class SupplierInput {
  static String? validate(String key, String? input) {
    final value = input?.trim() ?? '';
    if (value.isEmpty) return null;
    final n = double.tryParse(value);
    if (n == null || !n.isFinite) return 'أدخل رقماً صحيحاً';
    if (key == 'paymentTermsDays' && (int.tryParse(value) == null || n < 0)) {
      return 'أدخل عدد أيام صحيحاً';
    }
    if (key == 'rating' && (n < 0 || n > 5)) return 'التقييم من 0 إلى 5';
    if (key == 'creditLimit' && n < 0) return 'حد الائتمان لا يكون سالباً';
    return null;
  }
}
