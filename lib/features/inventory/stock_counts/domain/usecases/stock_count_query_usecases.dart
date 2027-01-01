import '../entities/count_store.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/stock_count.dart';
import '../repositories/stock_counts_repository.dart';

@lazySingleton
class StockCountQueryUseCases {
  final StockCountsRepository _repository;

  StockCountQueryUseCases(this._repository);

  Future<Either<Exception, StockCount?>> getById(int id) {
    return _repository.getCountById(id);
  }

  Future<Either<Exception, StockCount?>> getByNumber(
    String countNumber,
  ) {
    return _repository.getCountByNumber(countNumber);
  }

  Future<Either<Exception, StockCount>> getDetails(int id) {
    return _repository.getCountDetails(id);
  }

  Future<Either<Exception, List<StockCount>>> getAll() {
    return _repository.getAllCounts();
  }

  Future<Either<Exception, List<StockCount>>> getByStore(
    int storeId,
  ) {
    return _repository.getCountsByStore(storeId);
  }

  Future<Either<Exception, List<StockCount>>> getByStatus(
    StockCountStatus status,
  ) {
    return _repository.getCountsByStatus(status);
  }

  Future<Either<Exception, List<StockCount>>> getByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _repository.getCountsByDateRange(
      startDate: startDate,
      endDate: endDate,
    );
  }

  Stream<List<StockCount>> watchAll() {
    return _repository.watchAllCounts();
  }

  Stream<StockCount?> watchById(int id) {
    return _repository.watchCountById(id);
  }

  Stream<List<StockCount>> watchByStore(int storeId) {
    return _repository.watchCountsByStore(storeId);
  }

  Future<Map<int, String>> productNames(int countId) => _repository.productNames(countId);

  Future<List<CountStore>> activeStores() => _repository.activeStores();
}
