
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
class HomeDao extends DatabaseAccessor<AppDatabase>
    with _$HomeDaoMixin {
  HomeDao(super.db);

  // =====================================================
  // 1. عدد المنتجات
  // =====================================================

  Future<int> getProductsCount() async {
    final countExpression = products.id.count();

    final query = selectOnly(products)
      ..addColumns([countExpression]);

    final result = await query.getSingle();

    return result.read(countExpression) ?? 0;
  }

  // =====================================================
  // 2. عدد مبيعات اليوم
  // =====================================================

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

    final result = await query.getSingle();

    return result.read(countExpression) ?? 0;
  }

  // =====================================================
  // 3. إجمالي مبيعات اليوم
  // =====================================================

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

    final result = await query.getSingle();

    return (result.read(totalExpression) ?? 0).toDouble();
  }

  // =====================================================
  // 4. جلب سجلات المخزون المنخفض
  // =====================================================

  Future<Map<int, _StockSummary>> _getLowStockSummaries() async {
    final stockRows = await (select(productStocks)
          ..where(
            (table) => table.isActive.equals(true),
          ))
        .get();

    final summaries = <int, _StockSummary>{};

    for (final stock in stockRows) {
      final productId = stock.productId;

      final existing = summaries[productId];

      if (existing == null) {
        summaries[productId] = _StockSummary(
          productId: productId,
          quantity: stock.availableQuantity,
          minStock: stock.minStock,
        );
      } else {
        existing.quantity += stock.availableQuantity;
        existing.minStock += stock.minStock;
      }
    }

    summaries.removeWhere(
      (key, value) => value.quantity > value.minStock,
    );

    return summaries;
  }

  // =====================================================
  // 5. عدد المنتجات منخفضة المخزون
  // =====================================================

  Future<int> getLowStockCount() async {
    final summaries = await _getLowStockSummaries();

    return summaries.length;
  }

  // =====================================================
  // 6. آخر خمس مبيعات
  // =====================================================

  Future<List<SaleDb>> getRecentSales() async {
    return (select(sales)
          ..orderBy([
            (table) => OrderingTerm.desc(table.createdAt),
          ])
          ..limit(5))
        .get();
  }

  // =====================================================
  // 7. المنتجات منخفضة المخزون
  // =====================================================

  Future<List<LowStockProductData>> getLowStockProducts() async {
    final summaries = await _getLowStockSummaries();

    if (summaries.isEmpty) {
      return [];
    }

    final entries = summaries.values.toList()
      ..sort(
        (a, b) => a.quantity.compareTo(b.quantity),
      );

    final topEntries = entries.take(5).toList();

    final productIds = topEntries
        .map((entry) => entry.productId)
        .toList();

    // جلب المنتجات

    final productRows = await (select(products)
          ..where(
            (table) => table.id.isIn(productIds),
          ))
        .get();

    final productsById = {
      for (final product in productRows)
        product.id: product,
    };

    // جلب الباركود الافتراضي

    final barcodeRows = await (select(productBarcodes)
          ..where(
            (table) =>
                table.productId.isIn(productIds) &
                table.isDefault.equals(true) &
                table.isActive.equals(true),
          ))
        .get();

    final barcodesByProductId = {
      for (final barcode in barcodeRows)
        barcode.productId: barcode.barcode,
    };

    // تحويل البيانات

    return topEntries.map((entry) {
      final product = productsById[entry.productId]!;

      return LowStockProductData(
        id: product.id,
        name: product.name,
        barcode: barcodesByProductId[product.id] ?? '',
        quantity: entry.quantity,
        minStock: entry.minStock,
        salePrice: product.salePrice,
      );
    }).toList();
  }
}

// =======================================================
// ملخص مخزون المنتج
// =======================================================

class _StockSummary {
  final int productId;

  double quantity;
  double minStock;

  _StockSummary({
    required this.productId,
    required this.quantity,
    required this.minStock,
  });
}

// =======================================================
// بيانات المنتج منخفض المخزون
// =======================================================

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
