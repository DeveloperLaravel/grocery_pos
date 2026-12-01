import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../app_database.dart';
import '../tables/master_data/products/products_table.dart';
import '../tables/master_data/products/product_barcodes_table.dart';
import '../tables/inventory/product_stocks_table.dart';
import '../tables/sales/sales_table.dart';

part 'home_dao.g.dart';

@DriftAccessor(
  tables: [
    Products,
    ProductBarcodes,
    ProductStocks,
    Sales,
  ],
)
@lazySingleton
class HomeDao extends DatabaseAccessor<AppDatabase> with _$HomeDaoMixin {
  HomeDao(super.db);

  // عدد المنتجات
  Future<int> getProductsCount() async {
    final countExpression = products.id.count();

    final query = selectOnly(products)..addColumns([countExpression]);

    final row = await query.getSingle();

    return row.read(countExpression) ?? 0;
  }

  // عدد فواتير اليوم
  Future<int> getTodaySalesCount() async {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    final countExpression = sales.id.count();

    final query = selectOnly(sales)
      ..addColumns([countExpression])
      ..where(
        sales.createdAt.isBiggerOrEqualValue(start) &
            sales.createdAt.isSmallerThanValue(end),
      );

    final row = await query.getSingle();

    return row.read(countExpression) ?? 0;
  }

  // إجمالي مبيعات اليوم
  Future<double> getTodaySalesTotal() async {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    final totalExpression = sales.total.sum();

    final query = selectOnly(sales)
      ..addColumns([totalExpression])
      ..where(
        sales.createdAt.isBiggerOrEqualValue(start) &
            sales.createdAt.isSmallerThanValue(end),
      );

    final row = await query.getSingle();

    return (row.read(totalExpression) ?? 0).toDouble();
  }

  // عدد المنتجات منخفضة المخزون
  Future<int> getLowStockCount() async {
    final lowStocks = await (select(productStocks)
          ..where(
            (table) =>
                table.availableQuantity.isSmallerOrEqual(table.minStock) &
                table.isActive.equals(true),
          ))
        .get();

    return lowStocks.map((stock) => stock.productId).toSet().length;
  }

  // آخر خمس فواتير
  Future<List<SaleDb>> getRecentSales() {
    final query = select(sales)
      ..orderBy([
        (table) => OrderingTerm.desc(table.createdAt),
      ])
      ..limit(5);

    return query.get();
  }

  // المنتجات منخفضة المخزون
  Future<List<LowStockProductData>> getLowStockProducts() async {
    final lowStocks = await (select(productStocks)
          ..where(
            (table) =>
                table.availableQuantity.isSmallerOrEqual(table.minStock) &
                table.isActive.equals(true),
          )
          ..orderBy([
            (table) => OrderingTerm.asc(table.availableQuantity),
          ]))
        .get();

    if (lowStocks.isEmpty) {
      return [];
    }

    final lowestStockByProduct = <int, ProductStockDb>{};
    for (final stock in lowStocks) {
      final existing = lowestStockByProduct[stock.productId];
      if (existing == null ||
          stock.availableQuantity < existing.availableQuantity) {
        lowestStockByProduct[stock.productId] = stock;
      }
    }

    final entries = lowestStockByProduct.entries.toList()
      ..sort(
        (a, b) =>
            a.value.availableQuantity.compareTo(b.value.availableQuantity),
      );
    final lowStockEntries = entries.take(5).toList();
    final productIds = lowStockEntries.map((entry) => entry.key).toList();

    final productRows = await (select(products)
          ..where((table) => table.id.isIn(productIds)))
        .get();
    final productsById = {
      for (final product in productRows) product.id: product,
    };

    final barcodeRows = await (select(productBarcodes)
          ..where(
            (table) =>
                table.productId.isIn(productIds) &
                table.isDefault.equals(true) &
                table.isActive.equals(true),
          ))
        .get();
    final barcodesByProductId = {
      for (final barcode in barcodeRows) barcode.productId: barcode.barcode,
    };

    return lowStockEntries
        .map((entry) {
          final product = productsById[entry.key];
          if (product == null) {
            return null;
          }
          final stock = entry.value;
          return LowStockProductData(
            id: product.id,
            name: product.name,
            barcode: barcodesByProductId[product.id] ?? '',
            quantity: stock.availableQuantity,
            minStock: stock.minStock,
            salePrice: product.salePrice,
          );
        })
        .whereType<LowStockProductData>()
        .toList();
  }
}

class LowStockProductData {
  final int id;
  final String name;
  final String barcode;
  final double quantity;
  final double minStock;
  final double salePrice;

  const LowStockProductData({
    required this.id,
    required this.name,
    required this.barcode,
    required this.quantity,
    required this.minStock,
    required this.salePrice,
  });
}
