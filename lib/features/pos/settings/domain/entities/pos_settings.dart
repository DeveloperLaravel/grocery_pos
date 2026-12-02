
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_settings.freezed.dart';

@freezed
abstract class PosSetting with _$PosSetting {
  const factory PosSetting({
    required int id,
    required int terminalId,
    required int storeId,

    // General
    @Default('LYD') String currencyCode,
    @Default('د.ل') String currencySymbol,

    // Receipt
    @Default('thermal80') String receiptFormat,
    @Default(true) bool autoPrintReceipt,
    @Default(true) bool printAfterPayment,
    @Default(true) bool showLogo,
    @Default(true) bool showBarcode,

    // Sales
    @Default(true) bool confirmBeforeSale,
    @Default(false) bool allowNegativeStock,
    @Default(false) bool allowPriceEdit,
    @Default(true) bool allowDiscount,
    @Default(100.0) double maxDiscountPercent,
    @Default(false) bool requireCustomer,

    // Shifts
    @Default(true) bool requireOpenShift,
    @Default(true) bool requireClosingCount,
    @Default(false) bool allowMultipleShifts,

    // Held Sales
    @Default(true) bool allowHeldSales,

    // Payments
    @Default('cash') String defaultPaymentMethod,
    @Default(true) bool allowMixedPayments,
    @Default(true) bool allowCreditSales,

    // Barcode
    @Default(true) bool autoSearchBarcode,
    @Default(true) bool clearCartAfterSale,

    // Audit
    int? updatedBy,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PosSetting;
}
