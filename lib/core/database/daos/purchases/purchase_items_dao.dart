import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/purchases/purchase_items_table.dart';
import '../../tables/purchases/purchase_orders_table.dart';
import '../../tables/master_data/products/products_table.dart';
import '../../tables/master_data/products/product_units_table.dart';

part 'purchase_items_dao.g.dart';

@DriftAccessor(
  tables: [
    PurchaseItems,
    PurchaseOrders,
    Products,
    ProductUnits,
  ],
)
@lazySingleton
class PurchaseItemsDao extends DatabaseAccessor<AppDatabase>
    with _$PurchaseItemsDaoMixin {
  PurchaseItemsDao(super.db);

  // =========================================================
  // VALIDATION
  // =========================================================

  Future<void> _validateRelations({
    required int purchaseOrderId,
    required int productId,
    int? productUnitId,
  }) async {
    // Check purchase order
    final order = await (select(purchaseOrders)
          ..where((t) => t.id.equals(purchaseOrderId))
          ..limit(1))
        .getSingleOrNull();

    if (order == null) {
      throw StateError(
        'Purchase order $purchaseOrderId does not exist.',
      );
    }

    // Check product
    final product = await (select(products)
          ..where((t) => t.id.equals(productId))
          ..limit(1))
        .getSingleOrNull();

    if (product == null) {
      throw StateError(
        'Product $productId does not exist.',
      );
    }

    // Check unit belongs to this product
    if (productUnitId != null) {
      final unit = await (select(productUnits)
            ..where(
              (t) =>
                  t.id.equals(productUnitId) &
                  t.productId.equals(productId),
            )
            ..limit(1))
          .getSingleOrNull();

      if (unit == null) {
        throw StateError(
          'The selected unit does not belong to product $productId.',
        );
      }
    }
  }

  // =========================================================
  // GET ALL
  // =========================================================

  Future<List<PurchaseItemDb>> getAllPurchaseItems() {
    return (select(purchaseItems)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.id,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();
  }

  // =========================================================
  // GET BY ID
  // =========================================================

  Future<PurchaseItemDb?> getPurchaseItemById(int id) {
    return (select(purchaseItems)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  // =========================================================
  // GET BY PURCHASE ORDER
  // =========================================================

  Future<List<PurchaseItemDb>> getItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return (select(purchaseItems)
          ..where(
            (t) => t.purchaseOrderId.equals(purchaseOrderId),
          )
          ..orderBy([
            (t) => OrderingTerm(expression: t.id),
          ]))
        .get();
  }

  // =========================================================
  // WATCH BY PURCHASE ORDER
  // =========================================================

  Stream<List<PurchaseItemDb>> watchItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return (select(purchaseItems)
          ..where(
            (t) => t.purchaseOrderId.equals(purchaseOrderId),
          )
          ..orderBy([
            (t) => OrderingTerm(expression: t.id),
          ]))
        .watch();
  }

  // =========================================================
  // GET BY PRODUCT
  // =========================================================

  Future<List<PurchaseItemDb>> getItemsByProductId(
    int productId,
  ) {
    return (select(purchaseItems)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.id,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();
  }

  // =========================================================
  // WATCH BY PRODUCT
  // =========================================================

  Stream<List<PurchaseItemDb>> watchItemsByProductId(
    int productId,
  ) {
    return (select(purchaseItems)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.id),
          ]))
        .watch();
  }

  // =========================================================
  // INSERT
  // =========================================================

  Future<int> insertPurchaseItem(
    PurchaseItemsCompanion entry,
  ) async {
    if (!entry.purchaseOrderId.present ||
        !entry.productId.present) {
      throw ArgumentError(
        'purchaseOrderId and productId are required.',
      );
    }

    await _validateRelations(
      purchaseOrderId: entry.purchaseOrderId.value,
      productId: entry.productId.value,
      productUnitId: entry.productUnitId.present
          ? entry.productUnitId.value
          : null,
    );

    return into(purchaseItems).insert(entry);
  }

  // =========================================================
  // INSERT MANY
  // =========================================================

  Future<void> insertPurchaseItems(
    List<PurchaseItemsCompanion> entries,
  ) async {
    if (entries.isEmpty) return;

    await transaction(() async {
      for (final entry in entries) {
        if (!entry.purchaseOrderId.present ||
            !entry.productId.present) {
          throw ArgumentError(
            'purchaseOrderId and productId are required.',
          );
        }

        await _validateRelations(
          purchaseOrderId: entry.purchaseOrderId.value,
          productId: entry.productId.value,
          productUnitId: entry.productUnitId.present
              ? entry.productUnitId.value
              : null,
        );
      }

      await batch((batch) {
        batch.insertAll(
          purchaseItems,
          entries,
        );
      });
    });
  }

  // =========================================================
  // UPDATE
  // =========================================================

  Future<bool> updatePurchaseItem(
    int id,
    PurchaseItemsCompanion entry,
  ) async {
    return transaction(() async {
      final current = await getPurchaseItemById(id);

      if (current == null) return false;

      final purchaseOrderId = entry.purchaseOrderId.present
          ? entry.purchaseOrderId.value
          : current.purchaseOrderId;

      final productId = entry.productId.present
          ? entry.productId.value
          : current.productId;

      final productUnitId = entry.productUnitId.present
          ? entry.productUnitId.value
          : current.productUnitId;

      await _validateRelations(
        purchaseOrderId: purchaseOrderId,
        productId: productId,
        productUnitId: productUnitId,
      );

      final rows = await (update(purchaseItems)
            ..where((t) => t.id.equals(id)))
          .write(entry);

      return rows > 0;
    });
  }

  // =========================================================
  // DELETE BY ID
  // =========================================================

  Future<int> deletePurchaseItem(int id) {
    return (delete(purchaseItems)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  // =========================================================
  // DELETE BY PURCHASE ORDER
  // =========================================================

  Future<int> deleteItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return (delete(purchaseItems)
          ..where(
            (t) => t.purchaseOrderId.equals(purchaseOrderId),
          ))
        .go();
  }

  // =========================================================
  // DELETE BY PRODUCT
  // =========================================================

  Future<int> deleteItemsByProductId(int productId) {
    return (delete(purchaseItems)
          ..where((t) => t.productId.equals(productId)))
        .go();
  }

  // =========================================================
  // COUNT ITEMS IN PURCHASE ORDER
  // =========================================================

  Future<int> getPurchaseItemsCount(
    int purchaseOrderId,
  ) async {
    final count = purchaseItems.id.count();

    final query = selectOnly(purchaseItems)
      ..addColumns([count])
      ..where(
        purchaseItems.purchaseOrderId.equals(purchaseOrderId),
      );

    return await query
        .map((row) => row.read(count) ?? 0)
        .getSingle();
  }

  // =========================================================
  // COUNT DISTINCT PRODUCTS IN PURCHASE ORDER
  // =========================================================

  Future<int> getDistinctProductsCount(
    int purchaseOrderId,
  ) async {
    final count = purchaseItems.productId.count(distinct: true);

    final query = selectOnly(purchaseItems)
      ..addColumns([count])
      ..where(
        purchaseItems.purchaseOrderId.equals(purchaseOrderId),
      );

    return await query
        .map((row) => row.read(count) ?? 0)
        .getSingle();
  }

  // =========================================================
  // TOTAL QUANTITY
  // =========================================================

  Future<double> getTotalQuantity(
    int purchaseOrderId,
  ) async {
    final total = purchaseItems.quantity.sum();

    final query = selectOnly(purchaseItems)
      ..addColumns([total])
      ..where(
        purchaseItems.purchaseOrderId.equals(purchaseOrderId),
      );

    return await query
        .map((row) => row.read(total) ?? 0.0)
        .getSingle();
  }

  // =========================================================
  // TOTAL BASE QUANTITY
  // =========================================================

  Future<double> getTotalBaseQuantity(
    int purchaseOrderId,
  ) async {
    final total = purchaseItems.baseQuantity.sum();

    final query = selectOnly(purchaseItems)
      ..addColumns([total])
      ..where(
        purchaseItems.purchaseOrderId.equals(purchaseOrderId),
      );

    return await query
        .map((row) => row.read(total) ?? 0.0)
        .getSingle();
  }

  // =========================================================
  // PURCHASE ORDER TOTAL
  // =========================================================

  Future<double> getPurchaseOrderItemsTotal(
    int purchaseOrderId,
  ) async {
    final total = purchaseItems.total.sum();

    final query = selectOnly(purchaseItems)
      ..addColumns([total])
      ..where(
        purchaseItems.purchaseOrderId.equals(purchaseOrderId),
      );

    return await query
        .map((row) => row.read(total) ?? 0.0)
        .getSingle();
  }

  // =========================================================
  // PRODUCT PURCHASE COUNT
  // =========================================================

  Future<int> getProductPurchaseCount(
    int productId,
  ) async {
    final count = purchaseItems.id.count();

    final query = selectOnly(purchaseItems)
      ..addColumns([count])
      ..where(
        purchaseItems.productId.equals(productId),
      );

    return await query
        .map((row) => row.read(count) ?? 0)
        .getSingle();
  }

  // =========================================================
  // PRODUCT PURCHASE TOTAL QUANTITY
  // =========================================================

  Future<double> getProductTotalPurchasedQuantity(
    int productId,
  ) async {
    final total = purchaseItems.baseQuantity.sum();

    final query = selectOnly(purchaseItems)
      ..addColumns([total])
      ..where(
        purchaseItems.productId.equals(productId),
      );

    return await query
        .map((row) => row.read(total) ?? 0.0)
        .getSingle();
  }

  // =========================================================
  // CHECK PRODUCT IN PURCHASE ORDER
  // =========================================================

  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  }) async {
    final item = await (select(purchaseItems)
          ..where(
            (t) =>
                t.purchaseOrderId.equals(purchaseOrderId) &
                t.productId.equals(productId),
          )
          ..limit(1))
        .getSingleOrNull();

    return item != null;
  }

  // =========================================================
  // CHECK ITEM EXISTS
  // =========================================================

  Future<bool> purchaseItemExists(int id) async {
    final item = await (select(purchaseItems)
          ..where((t) => t.id.equals(id))
          ..limit(1))
        .getSingleOrNull();

    return item != null;
  }

  // =========================================================
  // DELETE ALL ITEMS
  // استخدمها فقط عند حذف مسودة أمر شراء
  // =========================================================

  Future<int> deleteAllPurchaseItems() {
    return delete(purchaseItems).go();
  }
}
