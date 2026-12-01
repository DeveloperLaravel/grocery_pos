
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_counts_repository.dart';

@lazySingleton
class StockCountCrudUseCases {
  final StockCountsRepository _repository;

  StockCountCrudUseCases(this._repository);

  Future<Either<Exception, int>> create({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  }) {
    return _repository.createCount(
      countNumber: countNumber,
      storeId: storeId,
      countDate: countDate,
      isBlindCount: isBlindCount,
      freezeStock: freezeStock,
      note: note,
      createdBy: createdBy,
    );
  }

  Future<Either<Exception, bool>> update({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  }) {
    return _repository.updateCount(
      id: id,
      countNumber: countNumber,
      storeId: storeId,
      countDate: countDate,
      isBlindCount: isBlindCount,
      freezeStock: freezeStock,
      note: note,
    );
  }

  Future<Either<Exception, bool>> delete(int id) {
    return _repository.deleteCount(id);
  }
}
