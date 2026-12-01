
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/stock_adjustment.dart';
import '../repositories/stock_adjustments_repository.dart';

@lazySingleton
class StockAdjustmentCrudUseCases {
  final StockAdjustmentsRepository _repository;

  StockAdjustmentCrudUseCases(this._repository);

  // Create
  Future<Either<Exception, int>> create(
    StockAdjustment adjustment,
  ) {
    return _repository.createAdjustment(adjustment);
  }

  // Update
  Future<Either<Exception, bool>> update(
    StockAdjustment adjustment,
  ) {
    return _repository.updateAdjustment(adjustment);
  }

  // Delete
  Future<Either<Exception, int>> delete(int id) {
    return _repository.deleteAdjustment(id);
  }
}
