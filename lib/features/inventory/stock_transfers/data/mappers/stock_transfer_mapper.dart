
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_transfer.dart';
import '../../domain/entities/stock_transfer_item.dart';

import '../models/stock_transfer_model.dart';
import '../models/stock_transfer_item_model.dart';


class StockTransferMapper {
  const StockTransferMapper._();

  // =====================================================
  // Transfer Item: Drift -> Model
  // =====================================================

  static StockTransferItemModel itemFromDb(
    StockTransferItemDb db,
  ) {
    return StockTransferItemModel(
      id: db.id,
      transferId: db.transferId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      unitName: db.unitName,
      enteredQuantity: db.enteredQuantity,
      conversionFactor: db.conversionFactor,
      baseQuantity: db.baseQuantity,
      shippedQuantity: db.shippedQuantity,
      receivedQuantity: db.receivedQuantity,
      unitCost: db.unitCost,
      totalCost: db.totalCost,
      note: db.note,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // =====================================================
  // Transfer: Drift -> Model
  // =====================================================

  static StockTransferModel fromDb(
    StockTransferDb db, {
    List<StockTransferItemDb> items = const [],
  }) {
    return StockTransferModel(
      id: db.id,
      transferNumber: db.transferNumber,
      fromStoreId: db.fromStoreId,
      toStoreId: db.toStoreId,
      status: db.status,
      transferDate: db.transferDate,
      expectedArrivalDate: db.expectedArrivalDate,
      shippedAt: db.shippedAt,
      receivedAt: db.receivedAt,
      note: db.note,
      createdBy: db.createdBy,
      approvedBy: db.approvedBy,
      shippedBy: db.shippedBy,
      receivedBy: db.receivedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      items: items.map(itemFromDb).toList(),
    );
  }

  // =====================================================
  // Item: Model -> Entity
  // =====================================================

  static StockTransferItem itemToEntity(
    StockTransferItemModel model,
  ) {
    return StockTransferItem(
      id: model.id,
      transferId: model.transferId,
      productId: model.productId,
      productUnitId: model.productUnitId,
      unitName: model.unitName,
      enteredQuantity: model.enteredQuantity,
      conversionFactor: model.conversionFactor,
      baseQuantity: model.baseQuantity,
      shippedQuantity: model.shippedQuantity,
      receivedQuantity: model.receivedQuantity,
      unitCost: model.unitCost,
      totalCost: model.totalCost,
      note: model.note,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // =====================================================
  // Transfer: Model -> Entity
  // =====================================================

  static StockTransfer toEntity(
    StockTransferModel model,
  ) {
    return StockTransfer(
      id: model.id,
      transferNumber: model.transferNumber,
      fromStoreId: model.fromStoreId,
      toStoreId: model.toStoreId,
      status: model.status,
      transferDate: model.transferDate,
      expectedArrivalDate: model.expectedArrivalDate,
      shippedAt: model.shippedAt,
      receivedAt: model.receivedAt,
      note: model.note,
      createdBy: model.createdBy,
      approvedBy: model.approvedBy,
      shippedBy: model.shippedBy,
      receivedBy: model.receivedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      items: model.items.map(itemToEntity).toList(),
    );
  }

  // =====================================================
  // Drift -> Entity
  // =====================================================

  static StockTransfer entityFromDb(
    StockTransferDb db, {
    List<StockTransferItemDb> items = const [],
  }) {
    return toEntity(fromDb(db, items: items));
  }

  static StockTransferItem itemEntityFromDb(
    StockTransferItemDb db,
  ) {
    return itemToEntity(itemFromDb(db));
  }
}
