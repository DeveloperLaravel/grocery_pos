
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/stock_adjustment.dart';
import '../repositories/stock_adjustments_repository.dart';

@lazySingleton
class StockAdjustmentQueryUseCases {
  final StockAdjustmentsRepository _repository;

  StockAdjustmentQueryUseCases(this._repository);

  // Get By ID
  Future<Either<Exception, StockAdjustment?>> getById(int id) {
    return _repository.getAdjustmentById(id);
  }

  // Get By Number
  Future<Either<Exception, StockAdjustment?>> getByNumber(
    String number,
  ) {
    return _repository.getAdjustmentByNumber(number);
  }

  // Get All
  Future<Either<Exception, List<StockAdjustment>>> getAll() {
    return _repository.getAllAdjustments();
  }

  // Get By Store
  Future<Either<Exception, List<StockAdjustment>>> getByStore(
    int storeId,
  ) {
    return _repository.getAdjustmentsByStore(storeId);
  }

  // Get By Status
  Future<Either<Exception, List<StockAdjustment>>> getByStatus(
    String status,
  ) {
    return _repository.getAdjustmentsByStatus(status);
  }

  // Watch All
  Stream<List<StockAdjustment>> watchAll() {
    return _repository.watchAllAdjustments();
  }

  // Watch By Store
  Stream<List<StockAdjustment>> watchByStore(int storeId) {
    return _repository.watchAdjustmentsByStore(storeId);
  }
}
