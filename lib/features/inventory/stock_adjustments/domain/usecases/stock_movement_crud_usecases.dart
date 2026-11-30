
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_movements_repository.dart';

@lazySingleton
class StockMovementCrudUseCases {
  final StockMovementsRepository _repository;

  StockMovementCrudUseCases(this._repository);

  Future<Either<Exception, int>> recordMovement({
    required int storeId,
    required int productId,
    int? productUnitId,
    required String movementNumber,
    required String movementType,
    String? referenceType,
    int? referenceId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    double? unitCost,
    String? note,
    int? createdBy,
    DateTime? movementDate,
    bool? adjustmentIsIncoming,
  }) {
    return _repository.recordMovement(
      storeId: storeId,
      productId: productId,
      productUnitId: productUnitId,
      movementNumber: movementNumber,
      movementType: movementType,
      referenceType: referenceType,
      referenceId: referenceId,
      enteredQuantity: enteredQuantity,
      conversionFactor: conversionFactor,
      unitName: unitName,
      unitCost: unitCost,
      note: note,
      createdBy: createdBy,
      movementDate: movementDate,
      adjustmentIsIncoming: adjustmentIsIncoming,
    );
  }

  Future<Either<Exception, bool>> transferStock({
    required int fromStoreId,
    required int toStoreId,
    required int productId,
    int? productUnitId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    required String movementNumber,
    double? unitCost,
    int? createdBy,
    String? note,
    DateTime? movementDate,
  }) {
    return _repository.transferStock(
      fromStoreId: fromStoreId,
      toStoreId: toStoreId,
      productId: productId,
      productUnitId: productUnitId,
      enteredQuantity: enteredQuantity,
      conversionFactor: conversionFactor,
      unitName: unitName,
      movementNumber: movementNumber,
      unitCost: unitCost,
      createdBy: createdBy,
      note: note,
      movementDate: movementDate,
    );
  }
}
