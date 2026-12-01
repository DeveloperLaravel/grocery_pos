
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/stock_adjustment_item.dart';
import '../repositories/stock_adjustments_repository.dart';

@lazySingleton
class StockAdjustmentItemsUseCases {
  final StockAdjustmentsRepository _repository;

  StockAdjustmentItemsUseCases(this._repository);

  // Get Items
  Future<Either<Exception, List<StockAdjustmentItem>>> getItems(
    int adjustmentId,
  ) {
    return _repository.getAdjustmentItems(adjustmentId);
  }

  // Watch Items
  Stream<List<StockAdjustmentItem>> watchItems(
    int adjustmentId,
  ) {
    return _repository.watchAdjustmentItems(adjustmentId);
  }

  // Add Item
  Future<Either<Exception, int>> add(
    StockAdjustmentItem item,
  ) {
    return _repository.addAdjustmentItem(item);
  }

  // Update Item
  Future<Either<Exception, bool>> update(
    StockAdjustmentItem item,
  ) {
    return _repository.updateAdjustmentItem(item);
  }

  // Delete Item
  Future<Either<Exception, int>> delete(int itemId) {
    return _repository.deleteAdjustmentItem(itemId);
  }

  // Replace All Items
  Future<Either<Exception, Unit>> replace({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  }) {
    return _repository.replaceAdjustmentItems(
      adjustmentId: adjustmentId,
      items: items,
    );
  }
}
