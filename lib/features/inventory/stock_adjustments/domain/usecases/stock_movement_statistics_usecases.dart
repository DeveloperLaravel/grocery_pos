
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_movements_repository.dart';

@lazySingleton
class StockMovementStatisticsUseCases {
  final StockMovementsRepository _repository;

  StockMovementStatisticsUseCases(this._repository);

  Future<Either<Exception, int>> countMovements() {
    return _repository.countMovements();
  }

  Future<Either<Exception, int>> countMovementsByStore(int storeId) {
    return _repository.countMovementsByStore(storeId);
  }

  Future<Either<Exception, int>> countMovementsByProduct(int productId) {
    return _repository.countMovementsByProduct(productId);
  }

  Future<Either<Exception, int>> countMovementsByType(String type) {
    return _repository.countMovementsByType(type);
  }

  Future<Either<Exception, double>> getCurrentStock({
    required int storeId,
    required int productId,
  }) {
    return _repository.getCurrentStock(
      storeId: storeId,
      productId: productId,
    );
  }

  Future<Either<Exception, double>> getAvailableStock({
    required int storeId,
    required int productId,
  }) {
    return _repository.getAvailableStock(
      storeId: storeId,
      productId: productId,
    );
  }

  Future<Either<Exception, double>> getAverageCost({
    required int storeId,
    required int productId,
  }) {
    return _repository.getAverageCost(
      storeId: storeId,
      productId: productId,
    );
  }
}
