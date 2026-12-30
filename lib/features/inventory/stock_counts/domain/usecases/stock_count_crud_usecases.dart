import 'stock_count_rules.dart';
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
    final input = StockCountRules.parse(countNumber, storeId.toString());
    if (input == null) {
      return Future.value(
        left<Exception, int>(Exception('أدخل رقم الجرد ورقم مخزن صحيح')),
      );
    }
    return _repository.createCount(
      countNumber: input.number,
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
    final input = StockCountRules.parse(countNumber, storeId.toString());
    if (input == null) {
      return Future.value(
        left<Exception, bool>(Exception('أدخل رقم الجرد ورقم مخزن صحيح')),
      );
    }
    return _repository.updateCount(
      id: id,
      countNumber: input.number,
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
