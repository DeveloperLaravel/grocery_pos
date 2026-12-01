
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_counts_repository.dart';

@lazySingleton
class StockCountStatisticsUseCases {
  final StockCountsRepository _repository;

  StockCountStatisticsUseCases(this._repository);

  Future<Either<Exception, int>> getTotalItems(int countId) {
    return _repository.getCountItemsCount(countId);
  }

  Future<Either<Exception, int>> getCountedItems(int countId) {
    return _repository.getCountedItemsCount(countId);
  }

  Future<Either<Exception, int>> getPendingItems(int countId) {
    return _repository.getPendingItemsCount(countId);
  }
}
