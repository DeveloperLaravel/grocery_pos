
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_movement.dart';
import '../../domain/repositories/stock_movements_repository.dart';
import '../database/stock_movements_local_datasource.dart';
import '../mappers/stock_movement_mapper.dart';

@LazySingleton(as: StockMovementsRepository)
class StockMovementsRepositoryImpl
    implements StockMovementsRepository {
  final StockMovementsLocalDataSource _localDataSource;

  StockMovementsRepositoryImpl(this._localDataSource);

  @override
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
  }) async {
    try {
      final id = await _localDataSource.recordMovement(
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

      return Right(id);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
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
  }) async {
    try {
      final result = await _localDataSource.transferStock(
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

      return Right(result);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getAllMovements({
    int? limit,
    int? offset,
  }) async {
    try {
      final models = await _localDataSource.getAllMovements(
        limit: limit,
        offset: offset,
      );

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, StockMovement?>> getMovementById(
    int id,
  ) async {
    try {
      final model = await _localDataSource.getMovementById(id);

      return Right(
        model == null ? null : StockMovementMapper.toEntity(model),
      );
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, StockMovement?>> getMovementByNumber(
    String number,
  ) async {
    try {
      final model = await _localDataSource.getMovementByNumber(number);

      return Right(
        model == null ? null : StockMovementMapper.toEntity(model),
      );
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getMovementsByProduct(
    int productId, {
    int? limit,
    int? offset,
  }) async {
    try {
      final models = await _localDataSource.getMovementsByProduct(
        productId,
        limit: limit,
        offset: offset,
      );

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getMovementsByStore(
    int storeId, {
    int? limit,
    int? offset,
  }) async {
    try {
      final models = await _localDataSource.getMovementsByStore(
        storeId,
        limit: limit,
        offset: offset,
      );

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getMovementsByType(
    String type,
  ) async {
    try {
      final models = await _localDataSource.getMovementsByType(type);

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getMovementsByReference({
    required String referenceType,
    required int referenceId,
  }) async {
    try {
      final models = await _localDataSource.getMovementsByReference(
        referenceType: referenceType,
        referenceId: referenceId,
      );

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<StockMovement>>> getMovementsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  }) async {
    try {
      final models = await _localDataSource.getMovementsByDateRange(
        startDate: startDate,
        endDate: endDate,
        storeId: storeId,
        productId: productId,
      );

      return Right(StockMovementMapper.toEntityList(models));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  // =====================================================
  // Watch
  // =====================================================

  @override
  Stream<Either<Exception, List<StockMovement>>> watchAllMovements() async* {
    try {
      await for (final models in _localDataSource.watchAllMovements()) {
        yield Right(StockMovementMapper.toEntityList(models));
      }
    } catch (e) {
      yield Left(Exception(e.toString()));
    }
  }

  @override
  Stream<Either<Exception, List<StockMovement>>>
      watchMovementsByProduct(int productId) async* {
    try {
      await for (final models
          in _localDataSource.watchMovementsByProduct(productId)) {
        yield Right(StockMovementMapper.toEntityList(models));
      }
    } catch (e) {
      yield Left(Exception(e.toString()));
    }
  }

  @override
  Stream<Either<Exception, List<StockMovement>>>
      watchMovementsByStore(int storeId) async* {
    try {
      await for (final models
          in _localDataSource.watchMovementsByStore(storeId)) {
        yield Right(StockMovementMapper.toEntityList(models));
      }
    } catch (e) {
      yield Left(Exception(e.toString()));
    }
  }

  // =====================================================
  // Statistics
  // =====================================================

  @override
  Future<Either<Exception, int>> countMovements() async {
    try {
      return Right(await _localDataSource.countMovements());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, int>> countMovementsByStore(int storeId) async {
    try {
      return Right(await _localDataSource.countMovementsByStore(storeId));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, int>> countMovementsByProduct(int productId) async {
    try {
      return Right(await _localDataSource.countMovementsByProduct(productId));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, int>> countMovementsByType(String type) async {
    try {
      return Right(await _localDataSource.countMovementsByType(type));
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  // =====================================================
  // Stock Balance
  // =====================================================

  @override
  Future<Either<Exception, double>> getCurrentStock({
    required int storeId,
    required int productId,
  }) async {
    try {
      return Right(
        await _localDataSource.getCurrentStock(
          storeId: storeId,
          productId: productId,
        ),
      );
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, double>> getAvailableStock({
    required int storeId,
    required int productId,
  }) async {
    try {
      return Right(
        await _localDataSource.getAvailableStock(
          storeId: storeId,
          productId: productId,
        ),
      );
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, double>> getAverageCost({
    required int storeId,
    required int productId,
  }) async {
    try {
      return Right(
        await _localDataSource.getAverageCost(
          storeId: storeId,
          productId: productId,
        ),
      );
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
