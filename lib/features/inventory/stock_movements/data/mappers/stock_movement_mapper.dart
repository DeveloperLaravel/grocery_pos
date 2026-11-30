
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_movement.dart';
import '../models/stock_movement_model.dart';

// استيراد StockMovementDb من ملف AppDatabase

class StockMovementMapper {
  const StockMovementMapper._();

  // =====================================================
  // Drift DB -> Model
  // =====================================================

  static StockMovementModel fromDb(StockMovementDb db) {
    return StockMovementModel(
      id: db.id,
      storeId: db.storeId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      movementNumber: db.movementNumber,
      movementType: db.movementType,
      referenceType: db.referenceType,
      referenceId: db.referenceId,
      enteredQuantity: db.enteredQuantity,
      conversionFactor: db.conversionFactor,
      quantity: db.quantity,
      unitName: db.unitName,
      previousQuantity: db.previousQuantity,
      newQuantity: db.newQuantity,
      unitCost: db.unitCost,
      totalCost: db.totalCost,
      note: db.note,
      createdBy: int.tryParse(db.createdBy ?? ''),
      movementDate: db.movementDate,
      createdAt: db.createdAt,
    );
  }

  // =====================================================
  // Model -> Domain Entity
  // =====================================================

  static StockMovement toEntity(StockMovementModel model) {
    return StockMovement(
      id: model.id,
      storeId: model.storeId,
      productId: model.productId,
      productUnitId: model.productUnitId,
      movementNumber: model.movementNumber,
      movementType: model.movementType,
      referenceType: model.referenceType,
      referenceId: model.referenceId,
      enteredQuantity: model.enteredQuantity,
      conversionFactor: model.conversionFactor,
      quantity: model.quantity,
      unitName: model.unitName,
      previousQuantity: model.previousQuantity,
      newQuantity: model.newQuantity,
      unitCost: model.unitCost,
      totalCost: model.totalCost,
      note: model.note,
      createdBy: model.createdBy,
      movementDate: model.movementDate,
      createdAt: model.createdAt,
    );
  }

  // =====================================================
  // Drift DB -> Domain Entity
  // =====================================================

  static StockMovement fromDbToEntity(StockMovementDb db) {
    return toEntity(fromDb(db));
  }

  // =====================================================
  // Model List -> Entity List
  // =====================================================

  static List<StockMovement> toEntityList(
    List<StockMovementModel> models,
  ) {
    return models.map(toEntity).toList(growable: false);
  }
}
