import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../app_database.dart';
import '../tables/master_data/products/products_table.dart';
import '../tables/returns/return_items_table.dart';
import '../tables/returns/returns_table.dart';
import '../tables/inventory/stock_movements_table.dart';
import '../tables/sales/sale_items_table.dart';
import '../tables/sales/sales_table.dart';

part 'database_maintenance_dao.g.dart';

@DriftAccessor(
  tables: [
    Products,
    Sales,
    SaleItems,
    StockMovements,
    Returns,
    ReturnItems,
  ],
)
@lazySingleton
class DatabaseMaintenanceDao extends DatabaseAccessor<AppDatabase>
    with _$DatabaseMaintenanceDaoMixin {
  DatabaseMaintenanceDao(super.db);

  // حذف المنتجات فقط
  //
  // سيفشل إذا كانت هناك منتجات مرتبطة بفواتير
  // أو مرتجعات بسبب العلاقات الخارجية.
  Future<void> clearProducts() async {
    await attachedDatabase.transaction(() async {
      await delete(stockMovements).go();

      await delete(products).go();
    });
  }

  // حذف جميع بيانات البرنامج
  Future<void> clearAllData() async {
    await attachedDatabase.transaction(() async {
      // أولاً تفاصيل المرتجعات
      await delete(returnItems).go();

      // ثانياً المرتجعات
      await delete(returns).go();

      // ثالثاً حركات المخزون
      await delete(stockMovements).go();

      // رابعاً تفاصيل الفواتير
      await delete(saleItems).go();

      // خامساً الفواتير
      await delete(sales).go();

      // أخيراً المنتجات
      await delete(products).go();
    });
  }
}
