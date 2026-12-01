
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';


class StockAdjustmentsMapper {
  const StockAdjustmentsMapper._();

  // =====================================================
  // Adjustment: Database -> Entity
  // =====================================================

  static StockAdjustment toEntity(
    StockAdjustmentDb db, {
    List<StockAdjustmentItem> items = const [],
  }) {
    return StockAdjustment(
      id: db.id,
      adjustmentNumber: db.adjustmentNumber,
      storeId: db.storeId,
      adjustmentType: db.adjustmentType,
      status: db.status,
      reasonType: db.reasonType,
      adjustmentDate: db.adjustmentDate,
      approvedAt: db.approvedAt,
      appliedAt: db.appliedAt,
      note: db.note,
      createdBy: db.createdBy,
      approvedBy: db.approvedBy,
      appliedBy: db.appliedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      items: items,
    );
  }

  // =====================================================
  // Item: Database -> Entity
  // =====================================================

  static StockAdjustmentItem itemToEntity(
    StockAdjustmentItemDb db,
  ) {
    return StockAdjustmentItem(
      id: db.id,
      adjustmentId: db.adjustmentId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      unitName: db.unitName,
      enteredQuantity: db.enteredQuantity,
      conversionFactor: db.conversionFactor,
      baseQuantity: db.baseQuantity,
      unitCost: db.unitCost,
      totalCost: db.totalCost,
      reason: db.reason,
      note: db.note,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // =====================================================
  // Adjustment: Entity -> Companion
  // =====================================================

  static StockAdjustmentsCompanion toCompanion(
    StockAdjustment entity,
  ) {
    return StockAdjustmentsCompanion(
      adjustmentNumber: Value(entity.adjustmentNumber),
      storeId: Value(entity.storeId),
      adjustmentType: Value(entity.adjustmentType),
      status: Value(entity.status),
      reasonType: Value(entity.reasonType),
      adjustmentDate: Value(entity.adjustmentDate),
      approvedAt: Value(entity.approvedAt),
      appliedAt: Value(entity.appliedAt),
      note: Value(entity.note),
      createdBy: Value(entity.createdBy),
      approvedBy: Value(entity.approvedBy),
      appliedBy: Value(entity.appliedBy),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(DateTime.now()),
    );
  }

  // =====================================================
  // Item: Entity -> Companion
  // =====================================================

  static StockAdjustmentItemsCompanion itemToCompanion(
    StockAdjustmentItem entity,
  ) {
    return StockAdjustmentItemsCompanion(
      adjustmentId: Value(entity.adjustmentId),
      productId: Value(entity.productId),
      productUnitId: Value(entity.productUnitId),
      unitName: Value(entity.unitName),
      enteredQuantity: Value(entity.enteredQuantity),
      conversionFactor: Value(entity.conversionFactor),
      baseQuantity: Value(entity.baseQuantity),
      unitCost: Value(entity.unitCost),
      totalCost: Value(entity.totalCost),
      reason: Value(entity.reason),
      note: Value(entity.note),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(DateTime.now()),
    );
  }
}