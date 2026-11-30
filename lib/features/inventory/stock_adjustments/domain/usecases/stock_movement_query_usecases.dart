
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/stock_movement.dart';
import '../repositories/stock_movements_repository.dart';

@lazySingleton
class StockMovementQueryUseCases {
  final StockMovementsRepository _repository;

  StockMovementQueryUseCases(this._repository);

  Future<Either<Exception, List<StockMovement>>> getAllMovements({
    int? limit,
    int? offset,
  }) {
    return _repository.getAllMovements(
      limit: limit,
      offset: offset,
    );
  }

  Future<Either<Exception, StockMovement?>> getMovementById(int id) {
    return _repository.getMovementById(id);
  }

  Future<Either<Exception, StockMovement?>> getMovementByNumber(
    String number,
  ) {
    return _repository.getMovementByNumber(number);
  }

  Future<Either<Exception, List<StockMovement>>> getMovementsByProduct(
    int productId, {
    int? limit,
    int? offset,
  }) {
    return _repository.getMovementsByProduct(
      productId,
      limit: limit,
      offset: offset,
    );
  }

  Future<Either<Exception, List<StockMovement>>> getMovementsByStore(
    int storeId, {
    int? limit,
    int? offset,
  }) {
    return _repository.getMovementsByStore(
      storeId,
      limit: limit,
      offset: offset,
    );
  }

  Future<Either<Exception, List<StockMovement>>> getMovementsByType(
    String type,
  ) {
    return _repository.getMovementsByType(type);
  }

  Future<Either<Exception, List<StockMovement>>> getMovementsByReference({
    required String referenceType,
    required int referenceId,
  }) {
    return _repository.getMovementsByReference(
      referenceType: referenceType,
      referenceId: referenceId,
    );
  }

  Future<Either<Exception, List<StockMovement>>> getMovementsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  }) {
    return _repository.getMovementsByDateRange(
      startDate: startDate,
      endDate: endDate,
      storeId: storeId,
      productId: productId,
    );
  }

  Stream<Either<Exception, List<StockMovement>>> watchAllMovements() {
    return _repository.watchAllMovements();
  }

  Stream<Either<Exception, List<StockMovement>>> watchMovementsByProduct(
    int productId,
  ) {
    return _repository.watchMovementsByProduct(productId);
  }

  Stream<Either<Exception, List<StockMovement>>> watchMovementsByStore(
    int storeId,
  ) {
    return _repository.watchMovementsByStore(storeId);
  }
}
