import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/tables/purchases/purchase_orders_table.dart';

import '../../app_database.dart';
import '../../tables/purchases/purchase_items_table.dart';

part 'purchase_orders_dao.g.dart';

@DriftAccessor(tables: [PurchaseOrders, PurchaseItems])
@lazySingleton
class PurchaseOrdersDao extends DatabaseAccessor<AppDatabase>
    with _$PurchaseOrdersDaoMixin {
  PurchaseOrdersDao(super.db);

  // =====================================================
  // INSERT
  // =====================================================

  Future<int> insertOrder(PurchaseOrdersCompanion order) {
    return into(purchaseOrders).insert(order);
  }

  // =====================================================
  // INSERT ORDER WITH ITEMS
  // =====================================================

  Future<int> insertOrderWithItems({
    required PurchaseOrdersCompanion order,
    required List<PurchaseItemsCompanion> items,
  }) {
    return attachedDatabase.purchaseTransactionsDao.insertOrderWithItems(
      order: order,
      items: items,
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<int> replaceDraft(
    int id,
    PurchaseOrdersCompanion header,
    List<PurchaseItemsCompanion> lines,
  ) => attachedDatabase.purchaseTransactionsDao.insertOrderWithItems(
    draftId: id,
    order: header,
    items: lines,
  );

  Future<bool> updateOrder(int id, PurchaseOrdersCompanion order) async {
    if ((order.paidAmount.present && order.paidAmount.value != 0) ||
        (order.status.present &&
            !{
              'draft',
              'confirmed',
              'cancelled',
            }.contains(order.status.value))) {
      throw StateError('لا يمكن تسجيل دفعة أو استلام بتعديل مباشر');
    }
    final updated =
        await (update(purchaseOrders)..where(
              (t) =>
                  t.id.equals(id) &
                  t.status.equals('draft') &
                  t.paidAmount.equals(0.0),
            ))
            .write(order.copyWith(updatedAt: Value(DateTime.now())));

    return updated > 0;
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<int> deleteOrder(int id) {
    return (delete(purchaseOrders)..where(
          (t) =>
              t.id.equals(id) &
              t.status.equals('draft') &
              t.paidAmount.equals(0.0),
        ))
        .go();
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<PurchaseOrderDb?> getOrderById(int id) {
    return (select(
      purchaseOrders,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // =====================================================
  // GET ALL
  // =====================================================

  Future<List<PurchaseOrderDb>> getAllOrders() {
    return (select(
      purchaseOrders,
    )..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)])).get();
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Stream<List<PurchaseOrderDb>> watchAllOrders() {
    return (select(
      purchaseOrders,
    )..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)])).watch();
  }

  // =====================================================
  // GET BY SUPPLIER
  // =====================================================

  Future<List<PurchaseOrderDb>> getOrdersBySupplier(int supplierId) {
    return (select(purchaseOrders)
          ..where((t) => t.supplierId.equals(supplierId))
          ..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)]))
        .get();
  }

  // =====================================================
  // WATCH BY SUPPLIER
  // =====================================================

  Stream<List<PurchaseOrderDb>> watchOrdersBySupplier(int supplierId) {
    return (select(purchaseOrders)
          ..where((t) => t.supplierId.equals(supplierId))
          ..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)]))
        .watch();
  }

  // =====================================================
  // GET BY STATUS
  // =====================================================

  Future<List<PurchaseOrderDb>> getOrdersByStatus(String status) {
    return (select(purchaseOrders)
          ..where((t) => t.status.equals(status))
          ..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)]))
        .get();
  }

  // =====================================================
  // GET PURCHASE ITEMS
  // =====================================================

  Future<List<PurchaseItemDb>> getOrderItems(int orderId) {
    return (select(
      purchaseItems,
    )..where((t) => t.purchaseOrderId.equals(orderId))).get();
  }

  // =====================================================
  // WATCH PURCHASE ITEMS
  // =====================================================

  Stream<List<PurchaseItemDb>> watchOrderItems(int orderId) {
    return (select(
      purchaseItems,
    )..where((t) => t.purchaseOrderId.equals(orderId))).watch();
  }

  // =====================================================
  // UPDATE ITEM
  // =====================================================

  Future<bool> updateOrderItem(int id, PurchaseItemsCompanion item) async {
    final updated = await (update(
      purchaseItems,
    )..where((t) => t.id.equals(id))).write(item);

    return updated > 0;
  }

  // =====================================================
  // DELETE ITEM
  // =====================================================

  Future<int> deleteOrderItem(int id) {
    return (delete(purchaseItems)..where((t) => t.id.equals(id))).go();
  }

  Future<void> setReceiptStatus(int orderId, String status) async {
    if (!{'confirmed', 'partially_received', 'received'}.contains(status)) {
      throw ArgumentError.value(status);
    }
    final rows =
        await (update(purchaseOrders)..where(
              (t) =>
                  t.id.equals(orderId) &
                  t.status.isIn(['confirmed', 'partially_received']),
            ))
            .write(
              PurchaseOrdersCompanion(
                status: Value(status),
                updatedAt: Value(DateTime.now()),
                completedAt: Value(
                  status == 'received' ? DateTime.now() : null,
                ),
              ),
            );
    if (rows != 1) throw StateError('تغيرت حالة الأمر');
  }
}
