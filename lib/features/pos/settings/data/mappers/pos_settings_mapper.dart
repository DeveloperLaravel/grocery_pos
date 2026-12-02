
import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';

import '../../domain/entities/pos_settings.dart';
import '../models/pos_setting_model.dart';

@lazySingleton
class PosSettingsMapper {
  // Drift DB -> Model
  PosSettingModel fromDb(PosSettingDb db) {
    return PosSettingModel(
      id: db.id,
      terminalId: db.terminalId,
      storeId: db.storeId,

      currencyCode: db.currencyCode,
      currencySymbol: db.currencySymbol,

      receiptFormat: db.receiptFormat,
      autoPrintReceipt: db.autoPrintReceipt,
      printAfterPayment: db.printAfterPayment,
      showLogo: db.showLogo,
      showBarcode: db.showBarcode,

      confirmBeforeSale: db.confirmBeforeSale,
      allowNegativeStock: db.allowNegativeStock,
      allowPriceEdit: db.allowPriceEdit,
      allowDiscount: db.allowDiscount,
      maxDiscountPercent: db.maxDiscountPercent,
      requireCustomer: db.requireCustomer,

      requireOpenShift: db.requireOpenShift,
      requireClosingCount: db.requireClosingCount,
      allowMultipleShifts: db.allowMultipleShifts,

      allowHeldSales: db.allowHeldSales,

      defaultPaymentMethod: db.defaultPaymentMethod,
      allowMixedPayments: db.allowMixedPayments,
      allowCreditSales: db.allowCreditSales,

      autoSearchBarcode: db.autoSearchBarcode,
      clearCartAfterSale: db.clearCartAfterSale,

      updatedBy: db.updatedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  PosSetting toEntity(PosSettingModel model) {
    return PosSetting(
      id: model.id,
      terminalId: model.terminalId,
      storeId: model.storeId,

      currencyCode: model.currencyCode,
      currencySymbol: model.currencySymbol,

      receiptFormat: model.receiptFormat,
      autoPrintReceipt: model.autoPrintReceipt,
      printAfterPayment: model.printAfterPayment,
      showLogo: model.showLogo,
      showBarcode: model.showBarcode,

      confirmBeforeSale: model.confirmBeforeSale,
      allowNegativeStock: model.allowNegativeStock,
      allowPriceEdit: model.allowPriceEdit,
      allowDiscount: model.allowDiscount,
      maxDiscountPercent: model.maxDiscountPercent,
      requireCustomer: model.requireCustomer,

      requireOpenShift: model.requireOpenShift,
      requireClosingCount: model.requireClosingCount,
      allowMultipleShifts: model.allowMultipleShifts,

      allowHeldSales: model.allowHeldSales,

      defaultPaymentMethod: model.defaultPaymentMethod,
      allowMixedPayments: model.allowMixedPayments,
      allowCreditSales: model.allowCreditSales,

      autoSearchBarcode: model.autoSearchBarcode,
      clearCartAfterSale: model.clearCartAfterSale,

      updatedBy: model.updatedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  PosSetting fromDbToEntity(PosSettingDb db) {
    return toEntity(fromDb(db));
  }

  // Entity -> Model
  PosSettingModel fromEntity(PosSetting entity) {
    return PosSettingModel(
      id: entity.id,
      terminalId: entity.terminalId,
      storeId: entity.storeId,

      currencyCode: entity.currencyCode,
      currencySymbol: entity.currencySymbol,

      receiptFormat: entity.receiptFormat,
      autoPrintReceipt: entity.autoPrintReceipt,
      printAfterPayment: entity.printAfterPayment,
      showLogo: entity.showLogo,
      showBarcode: entity.showBarcode,

      confirmBeforeSale: entity.confirmBeforeSale,
      allowNegativeStock: entity.allowNegativeStock,
      allowPriceEdit: entity.allowPriceEdit,
      allowDiscount: entity.allowDiscount,
      maxDiscountPercent: entity.maxDiscountPercent,
      requireCustomer: entity.requireCustomer,

      requireOpenShift: entity.requireOpenShift,
      requireClosingCount: entity.requireClosingCount,
      allowMultipleShifts: entity.allowMultipleShifts,

      allowHeldSales: entity.allowHeldSales,

      defaultPaymentMethod: entity.defaultPaymentMethod,
      allowMixedPayments: entity.allowMixedPayments,
      allowCreditSales: entity.allowCreditSales,

      autoSearchBarcode: entity.autoSearchBarcode,
      clearCartAfterSale: entity.clearCartAfterSale,

      updatedBy: entity.updatedBy,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // Entity -> Drift Companion
  PosSettingsCompanion toCompanion(PosSetting entity) {
    return PosSettingsCompanion(
      terminalId: Value(entity.terminalId),
      storeId: Value(entity.storeId),

      currencyCode: Value(entity.currencyCode),
      currencySymbol: Value(entity.currencySymbol),

      receiptFormat: Value(entity.receiptFormat),
      autoPrintReceipt: Value(entity.autoPrintReceipt),
      printAfterPayment: Value(entity.printAfterPayment),
      showLogo: Value(entity.showLogo),
      showBarcode: Value(entity.showBarcode),

      confirmBeforeSale: Value(entity.confirmBeforeSale),
      allowNegativeStock: Value(entity.allowNegativeStock),
      allowPriceEdit: Value(entity.allowPriceEdit),
      allowDiscount: Value(entity.allowDiscount),
      maxDiscountPercent: Value(entity.maxDiscountPercent),
      requireCustomer: Value(entity.requireCustomer),

      requireOpenShift: Value(entity.requireOpenShift),
      requireClosingCount: Value(entity.requireClosingCount),
      allowMultipleShifts: Value(entity.allowMultipleShifts),

      allowHeldSales: Value(entity.allowHeldSales),

      defaultPaymentMethod: Value(entity.defaultPaymentMethod),
      allowMixedPayments: Value(entity.allowMixedPayments),
      allowCreditSales: Value(entity.allowCreditSales),

      autoSearchBarcode: Value(entity.autoSearchBarcode),
      clearCartAfterSale: Value(entity.clearCartAfterSale),

      updatedBy: Value(entity.updatedBy),
      updatedAt: Value(DateTime.now()),
    );
  }

  // Entity -> Drift Companion for update
  PosSettingsCompanion toUpdateCompanion(PosSetting entity) {
    return toCompanion(entity).copyWith(
      id: Value(entity.id),
      createdAt: Value(entity.createdAt),
    );
  }
}
