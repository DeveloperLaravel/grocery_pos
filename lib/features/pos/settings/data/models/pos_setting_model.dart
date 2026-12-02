
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_setting_model.freezed.dart';

@freezed
abstract class PosSettingModel with _$PosSettingModel {
  const factory PosSettingModel({
    required int id,
    required int terminalId,
    required int storeId,

    @Default('LYD') String currencyCode,
    @Default('د.ل') String currencySymbol,

    @Default('thermal80') String receiptFormat,
    @Default(true) bool autoPrintReceipt,
    @Default(true) bool printAfterPayment,
    @Default(true) bool showLogo,
    @Default(true) bool showBarcode,

    @Default(true) bool confirmBeforeSale,
    @Default(false) bool allowNegativeStock,
    @Default(false) bool allowPriceEdit,
    @Default(true) bool allowDiscount,
    @Default(100.0) double maxDiscountPercent,
    @Default(false) bool requireCustomer,

    @Default(true) bool requireOpenShift,
    @Default(true) bool requireClosingCount,
    @Default(false) bool allowMultipleShifts,

    @Default(true) bool allowHeldSales,

    @Default('cash') String defaultPaymentMethod,
    @Default(true) bool allowMixedPayments,
    @Default(true) bool allowCreditSales,

    @Default(true) bool autoSearchBarcode,
    @Default(true) bool clearCartAfterSale,

    int? updatedBy,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PosSettingModel;
}
