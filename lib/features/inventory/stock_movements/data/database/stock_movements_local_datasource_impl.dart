import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/inventory/stock_movements_dao.dart';
import '../mappers/stock_movement_mapper.dart';
import '../models/stock_movement_model.dart';
import 'stock_movements_local_datasource.dart';

@LazySingleton(as: StockMovementsLocalDataSource)
class StockMovementsLocalDataSourceImpl
    implements StockMovementsLocalDataSource {
  final StockMovementsDao _dao;

  StockMovementsLocalDataSourceImpl(this._dao);

  @override
  Future<int> recordMovement({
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
    return _dao.recordMovement(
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

  @override
  Future<bool> transferStock({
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
  }) async {
    await _dao.transferStock(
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

    return true;
  }

  @override
  Future<List<StockMovementModel>> getAllMovements({
    int? limit,
    int? offset,
  }) async {
    final result = await _dao.getAllMovements(
      limit: limit,
      offset: offset,
    );

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Future<StockMovementModel?> getMovementById(int id) async {
    final result = await _dao.getMovementById(id);

    return result == null ? null : StockMovementMapper.fromDb(result);
  }

  @override
  Future<StockMovementModel?> getMovementByNumber(
    String number,
  ) async {
    final result = await _dao.getMovementByNumber(number);

    return result == null ? null : StockMovementMapper.fromDb(result);
  }

  @override
  Future<List<StockMovementModel>> getMovementsByProduct(
    int productId, {
    int? limit,
    int? offset,
  }) async {
    final result = await _dao.getMovementsByProduct(
      productId,
      limit: limit,
      offset: offset,
    );

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Future<List<StockMovementModel>> getMovementsByStore(
    int storeId, {
    int? limit,
    int? offset,
  }) async {
    final result = await _dao.getMovementsByStore(
      storeId,
      limit: limit,
      offset: offset,
    );

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Future<List<StockMovementModel>> getMovementsByType(
    String type,
  ) async {
    final result = await _dao.getMovementsByType(type);

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Future<List<StockMovementModel>> getMovementsByReference({
    required String referenceType,
    required int referenceId,
  }) async {
    final result = await _dao.getMovementsByReference(
      referenceType: referenceType,
      referenceId: referenceId,
    );

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Future<List<StockMovementModel>> getMovementsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  }) async {
    final result = await _dao.getMovementsByDateRange(
      startDate: startDate,
      endDate: endDate,
      storeId: storeId,
      productId: productId,
    );

    return result.map(StockMovementMapper.fromDb).toList();
  }

  @override
  Stream<List<StockMovementModel>> watchAllMovements() {
    return _dao.watchAllMovements().map(
          (items) => items.map(StockMovementMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<StockMovementModel>> watchMovementsByProduct(
    int productId,
  ) {
    return _dao.watchMovementsByProduct(productId).map(
          (items) => items.map(StockMovementMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<StockMovementModel>> watchMovementsByStore(
    int storeId,
  ) {
    return _dao.watchMovementsByStore(storeId).map(
          (items) => items.map(StockMovementMapper.fromDb).toList(),
        );
  }

  @override
  Future<int> countMovements() => _dao.countMovements();

  @override
  Future<int> countMovementsByStore(int storeId) =>
      _dao.countMovementsByStore(storeId);

  @override
  Future<int> countMovementsByProduct(int productId) =>
      _dao.countMovementsByProduct(productId);

  @override
  Future<int> countMovementsByType(String type) =>
      _dao.countMovementsByType(type);

  @override
  Future<double> getCurrentStock({
    required int storeId,
    required int productId,
  }) {
    return _dao.getCurrentStock(
      storeId: storeId,
      productId: productId,
    );
  }

  @override
  Future<double> getAvailableStock({
    required int storeId,
    required int productId,
  }) {
    return _dao.getAvailableStock(
      storeId: storeId,
      productId: productId,
    );
  }

  @override
  Future<double> getAverageCost({
    required int storeId,
    required int productId,
  }) {
    return _dao.getAverageCost(
      storeId: storeId,
      productId: productId,
    );
  }
}
