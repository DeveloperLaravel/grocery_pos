
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

import '../../tables/inventory/stock_adjustments_table.dart';
import '../../tables/inventory/stock_adjustment_items_table.dart';

part 'stock_adjustments_dao.g.dart';

@DriftAccessor(
  tables: [
    StockAdjustments,
    StockAdjustmentItems,
  ],
)
@lazySingleton
class StockAdjustmentsDao extends DatabaseAccessor<AppDatabase>
    with _$StockAdjustmentsDaoMixin {
  StockAdjustmentsDao(super.db);

  // =====================================================
  // Create
  // =====================================================

  Future<int> createAdjustment({
    required StockAdjustmentsCompanion adjustment,
    required List<StockAdjustmentItemsCompanion> items,
  }) async {
    return transaction(() async {
      final adjustmentId = await into(stockAdjustments).insert(
        adjustment,
      );

      for (final item in items) {
        await into(stockAdjustmentItems).insert(
          item.copyWith(
            adjustmentId: Value(adjustmentId),
          ),
        );
      }

      return adjustmentId;
    });
  }

  // =====================================================
  // Update
  // =====================================================

  Future<bool> updateAdjustment(
    int id,
    StockAdjustmentsCompanion adjustment,
  ) async {
    final updated = await (update(stockAdjustments)
          ..where((t) =>
              t.id.equals(id) &
              t.status.equals('draft')))
        .write(
      adjustment.copyWith(
        updatedAt: Value(DateTime.now()),
      ),
    );

    return updated > 0;
  }

  // =====================================================
  // Delete
  // =====================================================

  Future<int> deleteAdjustment(int id) async {
    return (delete(stockAdjustments)
          ..where((t) =>
              t.id.equals(id) &
              t.status.equals('draft')))
        .go();
  }

  // =====================================================
  // Get By ID
  // =====================================================

  Future<StockAdjustmentDb?> getAdjustmentById(
    int id,
  ) {
    return (select(stockAdjustments)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  // =====================================================
  // Get By Number
  // =====================================================

  Future<StockAdjustmentDb?> getAdjustmentByNumber(
    String number,
  ) {
    return (select(stockAdjustments)
          ..where((t) => t.adjustmentNumber.equals(number)))
        .getSingleOrNull();
  }

  // =====================================================
  // Get All
  // =====================================================

  Future<List<StockAdjustmentDb>> getAllAdjustments() {
    return (select(stockAdjustments)
          ..orderBy([
            (t) => OrderingTerm.desc(t.adjustmentDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  // =====================================================
  // Get By Store
  // =====================================================

  Future<List<StockAdjustmentDb>> getAdjustmentsByStore(
    int storeId,
  ) {
    return (select(stockAdjustments)
          ..where((t) => t.storeId.equals(storeId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.adjustmentDate),
          ]))
        .get();
  }

  // =====================================================
  // Get By Status
  // =====================================================

  Future<List<StockAdjustmentDb>> getAdjustmentsByStatus(
    String status,
  ) {
    return (select(stockAdjustments)
          ..where((t) => t.status.equals(status))
          ..orderBy([
            (t) => OrderingTerm.desc(t.adjustmentDate),
          ]))
        .get();
  }

  // =====================================================
  // Watch All
  // =====================================================

  Stream<List<StockAdjustmentDb>> watchAllAdjustments() {
    return (select(stockAdjustments)
          ..orderBy([
            (t) => OrderingTerm.desc(t.adjustmentDate),
          ]))
        .watch();
  }

  // =====================================================
  // Watch By Store
  // =====================================================

  Stream<List<StockAdjustmentDb>> watchAdjustmentsByStore(
    int storeId,
  ) {
    return (select(stockAdjustments)
          ..where((t) => t.storeId.equals(storeId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.adjustmentDate),
          ]))
        .watch();
  }

  // =====================================================
  // Adjustment Items
  // =====================================================

  Future<List<StockAdjustmentItemDb>> getAdjustmentItems(
    int adjustmentId,
  ) {
    return (select(stockAdjustmentItems)
          ..where((t) => t.adjustmentId.equals(adjustmentId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  Stream<List<StockAdjustmentItemDb>> watchAdjustmentItems(
    int adjustmentId,
  ) {
    return (select(stockAdjustmentItems)
          ..where((t) => t.adjustmentId.equals(adjustmentId)))
        .watch();
  }

  // =====================================================
  // Add Item
  // =====================================================

  Future<int> addAdjustmentItem(
    StockAdjustmentItemsCompanion item,
  ) async {
    return transaction(() async {
      final adjustment = await (select(stockAdjustments)
            ..where((t) =>
                t.id.equals(item.adjustmentId.value) &
                t.status.equals('draft')))
          .getSingleOrNull();

      if (adjustment == null) {
        throw StateError('Adjustment not found or not editable.');
      }

      return into(stockAdjustmentItems).insert(item);
    });
  }

  // =====================================================
  // Update Item
  // =====================================================

  Future<bool> updateAdjustmentItem(
    int itemId,
    StockAdjustmentItemsCompanion item,
  ) async {
    return transaction(() async {
      final existing = await (select(stockAdjustmentItems)
            ..where((t) => t.id.equals(itemId)))
          .getSingleOrNull();

      if (existing == null) return false;

      final adjustment = await (select(stockAdjustments)
            ..where((t) =>
                t.id.equals(existing.adjustmentId) &
                t.status.equals('draft')))
          .getSingleOrNull();

      if (adjustment == null) return false;

      final updated = await (update(stockAdjustmentItems)
            ..where((t) => t.id.equals(itemId)))
          .write(
        item.copyWith(
          updatedAt: Value(DateTime.now()),
        ),
      );

      return updated > 0;
    });
  }

  // =====================================================
  // Delete Item
  // =====================================================

  Future<int> deleteAdjustmentItem(int itemId) async {
    return transaction(() async {
      final existing = await (select(stockAdjustmentItems)
            ..where((t) => t.id.equals(itemId)))
          .getSingleOrNull();

      if (existing == null) return 0;

      final adjustment = await (select(stockAdjustments)
            ..where((t) =>
                t.id.equals(existing.adjustmentId) &
                t.status.equals('draft')))
          .getSingleOrNull();

      if (adjustment == null) return 0;

      return (delete(stockAdjustmentItems)
            ..where((t) => t.id.equals(itemId)))
          .go();
    });
  }

  // =====================================================
  // Replace Items
  // =====================================================

  Future<void> replaceAdjustmentItems({
    required int adjustmentId,
    required List<StockAdjustmentItemsCompanion> items,
  }) async {
    await transaction(() async {
      final adjustment = await (select(stockAdjustments)
            ..where((t) =>
                t.id.equals(adjustmentId) &
                t.status.equals('draft')))
          .getSingleOrNull();

      if (adjustment == null) {
        throw StateError('Adjustment not found or not editable.');
      }

      await (delete(stockAdjustmentItems)
            ..where((t) =>
                t.adjustmentId.equals(adjustmentId)))
          .go();

      for (final item in items) {
        await into(stockAdjustmentItems).insert(
          item.copyWith(
            adjustmentId: Value(adjustmentId),
          ),
        );
      }
    });
  }

  // =====================================================
  // Approve
  // =====================================================

  Future<bool> approveAdjustment({
    required int id,
    String? approvedBy,
  }) async {
    final now = DateTime.now();

    final result = await (update(stockAdjustments)
          ..where((t) =>
              t.id.equals(id) &
              t.status.equals('draft')))
        .write(
      StockAdjustmentsCompanion(
        status: const Value('approved'),
        approvedAt: Value(now),
        approvedBy: Value(approvedBy),
        updatedAt: Value(now),
      ),
    );

    return result > 0;
  }

  // =====================================================
  // Apply
  // =====================================================

  Future<bool> applyAdjustment({
    required int id,
    String? appliedBy,
  }) async {
    final now = DateTime.now();

    final result = await (update(stockAdjustments)
          ..where((t) =>
              t.id.equals(id) &
              t.status.equals('approved')))
        .write(
      StockAdjustmentsCompanion(
        status: const Value('applied'),
        appliedAt: Value(now),
        appliedBy: Value(appliedBy),
        updatedAt: Value(now),
      ),
    );

    return result > 0;
  }

  // =====================================================
  // Cancel
  // =====================================================

  Future<bool> cancelAdjustment(int id) async {
    final result = await (update(stockAdjustments)
          ..where((t) =>
              t.id.equals(id) &
              t.status.isIn(['draft', 'approved'])))
        .write(
      StockAdjustmentsCompanion(
        status: const Value('cancelled'),
        updatedAt: Value(DateTime.now()),
      ),
    );

    return result > 0;
  }
}