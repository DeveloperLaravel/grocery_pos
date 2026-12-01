
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_count.dart';
import '../../domain/entities/stock_count_item.dart';

import '../models/stock_count_model.dart';
import '../models/stock_count_item_model.dart';


class StockCountMapper {
  const StockCountMapper._();

  // =====================================================
  // Count
  // =====================================================

  static StockCountModel fromDb(StockCountDb db) {
    return StockCountModel(
      id: db.id,
      countNumber: db.countNumber,
      storeId: db.storeId,
      status: db.status,
      countDate: db.countDate,
      startedAt: db.startedAt,
      completedAt: db.completedAt,
      approvedAt: db.approvedAt,
      appliedAt: db.appliedAt,
      isBlindCount: db.isBlindCount,
      freezeStock: db.freezeStock,
      note: db.note,
      createdBy: db.createdBy,
      countedBy: db.countedBy,
      approvedBy: db.approvedBy,
      appliedBy: db.appliedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static StockCount toEntity(StockCountModel model) {
    return model.toEntity();
  }

  // =====================================================
  // Count Item
  // =====================================================

  static StockCountItemModel itemFromDb(
    StockCountItemDb db,
  ) {
    return StockCountItemModel(
      id: db.id,
      countId: db.countId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      unitName: db.unitName,
      conversionFactor: db.conversionFactor,
      systemQuantity: db.systemQuantity,
      countedEnteredQuantity: db.countedEnteredQuantity,
      countedQuantity: db.countedQuantity,
      difference: db.difference,
      unitCost: db.unitCost,
      note: db.note,
      countedAt: db.countedAt,
      countedBy: db.countedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static StockCountItem itemToEntity(
    StockCountItemModel model,
  ) {
    return model.toEntity();
  }

  // =====================================================
  // Lists
  // =====================================================

  static List<StockCountModel> fromDbList(
    List<StockCountDb> rows,
  ) {
    return rows.map(fromDb).toList();
  }

  static List<StockCountItemModel> itemsFromDbList(
    List<StockCountItemDb> rows,
  ) {
    return rows.map(itemFromDb).toList();
  }

  static List<StockCount> toEntityList(
    List<StockCountModel> models,
  ) {
    return models.map(toEntity).toList();
  }

  static List<StockCountItem> itemsToEntityList(
    List<StockCountItemModel> models,
  ) {
    return models.map(itemToEntity).toList();
  }

  // =====================================================
  // Details
  // =====================================================

  static StockCountModel withItems({
    required StockCountDb count,
    required List<StockCountItemDb> items,
  }) {
    return fromDb(count).copyWith(
      items: itemsFromDbList(items),
    );
  }
}
