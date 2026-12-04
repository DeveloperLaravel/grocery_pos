import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/inventory/stock_counts_dao.dart';
import '../../core/database/daos/inventory/stock_movements_dao.dart';
import '../../core/database/daos/inventory/stock_transfers_dao.dart';
import '../../core/database/daos/inventory/stores_dao.dart';
import '../../core/database/daos/master_data/parties/suppliers_dao.dart';
import '../../core/database/daos/master_data/products/categories_dao.dart';
import '../../core/database/daos/master_data/products/product_barcodes_dao.dart';
import '../../core/database/daos/master_data/products/product_images_dao.dart';
import '../../core/database/daos/master_data/products/product_units_dao.dart';
import '../../core/database/daos/pos/cash_registers_dao.dart';
import '../../core/database/daos/pos/cashier_shifts_dao.dart';
import '../../core/database/daos/pos/pos_held_sale_items_dao.dart';
import '../../core/database/daos/pos/pos_held_sales_dao.dart';
import '../../core/database/daos/pos/pos_terminals_dao.dart';
import '../../core/database/daos/purchases/purchase_items_dao.dart';
import '../../core/database/daos/purchases/purchase_orders_dao.dart';
import '../../core/database/daos/purchases/purchase_receipt_items_dao.dart';
import '../../core/database/daos/purchases/purchase_receipts_dao.dart';
import '../../features/master_data/suppliers/data/mappers/supplier_mapper.dart';

@module
abstract class AppModule {
  // ============================================
  // Local Database - Drift
  // ============================================

  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();

  @lazySingleton
  ProductImagesDao productImagesDao(AppDatabase database) =>
      database.productImagesDao;

  @lazySingleton
  StockCountsDao stockCountsDao(AppDatabase database) =>
      database.stockCountsDao;

  @lazySingleton
  ProductBarcodesDao productBarcodesDao(AppDatabase database) =>
      database.productBarcodesDao;

  @lazySingleton
  SuppliersDao suppliersDao(AppDatabase database) =>
      database.suppliersDao;

  @lazySingleton
  SupplierMapper get supplierMapper => const SupplierMapper();

  @lazySingleton
  PosHeldSalesDao posHeldSalesDao(AppDatabase database) =>
      database.posHeldSalesDao;

  @lazySingleton
  PosHeldSaleItemsDao posHeldSaleItemsDao(AppDatabase database) =>
      database.posHeldSaleItemsDao;

  @lazySingleton
  StockTransfersDao stockTransfersDao(AppDatabase database) =>
      database.stockTransfersDao;

  @lazySingleton
  PurchaseReceiptsDao purchaseReceiptsDao(AppDatabase database) =>
      database.purchaseReceiptsDao;

  @lazySingleton
  PurchaseReceiptItemsDao purchaseReceiptItemsDao(AppDatabase database) =>
      database.purchaseReceiptItemsDao;

  @lazySingleton
  ProductUnitsDao productUnitsDao(AppDatabase database) =>
      database.productUnitsDao;

  @lazySingleton
  StockMovementsDao stockMovementsDao(AppDatabase database) =>
      database.stockMovementsDao;

  @lazySingleton
  StoresDao storesDao(AppDatabase database) => database.storesDao;

  @lazySingleton
  CategoriesDao categoriesDao(AppDatabase database) =>
      database.categoriesDao;

  @lazySingleton
  CashRegistersDao cashRegistersDao(AppDatabase database) =>
      database.cashRegistersDao;

  @lazySingleton
  CashierShiftsDao cashierShiftsDao(AppDatabase database) =>
      database.cashierShiftsDao;

  @lazySingleton
  PosTerminalsDao posTerminalsDao(AppDatabase database) =>
      database.posTerminalsDao;

  @lazySingleton
  PurchaseOrdersDao purchaseOrdersDao(AppDatabase database) =>
      database.purchaseOrdersDao;

  @lazySingleton
  PurchaseItemsDao purchaseItemsDao(AppDatabase database) =>
      database.purchaseItemsDao;

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}
