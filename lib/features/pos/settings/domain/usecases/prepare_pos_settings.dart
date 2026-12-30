import '../entities/pos_settings.dart';

abstract final class PreparePosSettings {
  static PosSetting defaults(int terminalId, int storeId) => PosSetting(
    id: 0,
    terminalId: terminalId,
    storeId: storeId,
    createdAt: DateTime.now(),
  );
  static const discountError = 'نسبة الخصم يجب أن تكون بين 0 و100.';
  static String? validate(PosSetting value) {
    if (value.terminalId <= 0 || value.storeId <= 0) {
      return 'بيانات الجهاز أو المتجر غير صحيحة.';
    }
    final n = value.maxDiscountPercent;
    if (!n.isFinite || n < 0 || n > 100) {
      return discountError;
    }
    return null;
  }

  static PosSetting fromForm({
    required PosSetting draft,
    required PosSetting? saved,
    required int terminalId,
    required int storeId,
    required String discount,
    required String currency,
    required String symbol,
  }) {
    if (saved != null &&
        (saved.terminalId != terminalId || saved.storeId != storeId)) {
      throw const FormatException('بيانات الجهاز لا تطابق المتجر.');
    }
    final value = draft.copyWith(
      id: saved?.id ?? 0,
      createdAt: saved?.createdAt ?? draft.createdAt,
      terminalId: terminalId,
      storeId: storeId,
      currencyCode: currency.trim(),
      currencySymbol: symbol.trim(),
      maxDiscountPercent: double.tryParse(discount.trim()) ?? double.nan,
    );
    final error = validate(value);
    if (error != null) {
      throw FormatException(error);
    }
    return value;
  }
}
