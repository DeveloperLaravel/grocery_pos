
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/stock_count_item.dart';
import '../repositories/stock_counts_repository.dart';

@lazySingleton
class StockCountItemUseCases {
  final StockCountsRepository _repository;

  StockCountItemUseCases(this._repository);

  Future<Either<Exception, int>> add({
    required int countId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    double unitCost = 0,
    String? note,
  }) {
    return _repository.addCountItem(
      countId: countId,
      productId: productId,
      productUnitId: productUnitId,
      unitName: unitName,
      conversionFactor: conversionFactor,
      systemQuantity: systemQuantity,
      countedEnteredQuantity: countedEnteredQuantity,
      countedQuantity: countedQuantity,
      difference: difference,
      unitCost: unitCost,
      note: note,
    );
  }

  Future<Either<Exception, bool>> update({
    required int id,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    required double unitCost,
    String? note,
    DateTime? countedAt,
    String? countedBy,
  }) {
    return _repository.updateCountItem(
      id: id,
      productUnitId: productUnitId,
      unitName: unitName,
      conversionFactor: conversionFactor,
      systemQuantity: systemQuantity,
      countedEnteredQuantity: countedEnteredQuantity,
      countedQuantity: countedQuantity,
      difference: difference,
      unitCost: unitCost,
      note: note,
      countedAt: countedAt,
      countedBy: countedBy,
    );
  }

  Future<Either<Exception, bool>> delete(int id) {
    return _repository.deleteCountItem(id);
  }

  Future<Either<Exception, bool>> deleteAll(int countId) {
    return _repository.deleteCountItems(countId);
  }

  Future<Either<Exception, StockCountItem?>> getById(int id) {
    return _repository.getCountItemById(id);
  }

  Future<Either<Exception, List<StockCountItem>>> getAll(
    int countId,
  ) {
    return _repository.getCountItems(countId);
  }

  Stream<List<StockCountItem>> watch(int countId) {
    return _repository.watchCountItems(countId);
  }
}
