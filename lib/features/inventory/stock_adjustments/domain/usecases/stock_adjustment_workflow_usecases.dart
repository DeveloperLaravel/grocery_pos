
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/stock_adjustments_repository.dart';

@lazySingleton
class StockAdjustmentWorkflowUseCases {
  final StockAdjustmentsRepository _repository;

  StockAdjustmentWorkflowUseCases(this._repository);

  // Approve
  Future<Either<Exception, bool>> approve({
    required int id,
    String? approvedBy,
  }) {
    return _repository.approveAdjustment(
      id: id,
      approvedBy: approvedBy,
    );
  }

  // Apply
  Future<Either<Exception, bool>> apply({
    required int id,
    String? appliedBy,
  }) {
    return _repository.applyAdjustment(
      id: id,
      appliedBy: appliedBy,
    );
  }

  // Cancel
  Future<Either<Exception, bool>> cancel(int id) {
    return _repository.cancelAdjustment(id);
  }
}
