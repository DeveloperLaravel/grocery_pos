
import '../../domain/entities/home_dashboard.dart';
import '../models/home_dashboard_model.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/home_dao.dart';

class HomeDashboardMapper {
  const HomeDashboardMapper._();

  // ==============================
  // Database -> Model
  // ==============================

  static HomeSaleModel saleToModel(SaleDb db) {
    return HomeSaleModel(
      id: db.id,
      invoiceNumber: db.invoiceNumber,
      total: db.total,
      paidAmount: db.paidAmount,
      paymentMethod: db.paymentMethod,
      createdAt: db.createdAt,
    );
  }

  static HomeLowStockProductModel productToModel(
    LowStockProductData db,
  ) {
    return HomeLowStockProductModel(
      id: db.id,
      name: db.name,
      barcode: db.barcode,
      quantity: db.quantity,
      minStock: db.minStock,
      salePrice: db.salePrice,
    );
  }

  // ==============================
  // Model -> Entity
  // ==============================

  static HomeSale saleToEntity(HomeSaleModel model) {
    return HomeSale(
      id: model.id,
      invoiceNumber: model.invoiceNumber,
      total: model.total,
      paidAmount: model.paidAmount,
      paymentMethod: model.paymentMethod,
      createdAt: model.createdAt,
    );
  }

  static HomeLowStockProduct productToEntity(
    HomeLowStockProductModel model,
  ) {
    return HomeLowStockProduct(
      id: model.id,
      name: model.name,
      barcode: model.barcode,
      quantity: model.quantity,
      minStock: model.minStock,
      salePrice: model.salePrice,
    );
  }

  static HomeDashboard toEntity(
    HomeDashboardModel model,
  ) {
    return HomeDashboard(
      productsCount: model.productsCount,
      todaySalesCount: model.todaySalesCount,
      todaySalesTotal: model.todaySalesTotal,
      lowStockCount: model.lowStockCount,
      recentSales: model.recentSales
          .map(saleToEntity)
          .toList(growable: false),
      lowStockProducts: model.lowStockProducts
          .map(productToEntity)
          .toList(growable: false),
    );
  }
}
