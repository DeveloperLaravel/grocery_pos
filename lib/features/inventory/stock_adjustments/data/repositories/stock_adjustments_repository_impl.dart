
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';

import '../../domain/repositories/stock_adjustments_repository.dart';

import '../database/stock_adjustments_local_datasource.dart';

@LazySingleton(as: StockAdjustmentsRepository)
class StockAdjustmentsRepositoryImpl
    implements StockAdjustmentsRepository {
  final StockAdjustmentsLocalDataSource _localDataSource;

  StockAdjustmentsRepositoryImpl(this._localDataSource);

  // =====================================================
  // Error Handler
  // =====================================================

  Future<Either<Exception, T>> _execute<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(
        error is Exception
            ? error
            : Exception(error.toString()),
      );
    }
  }

  // =====================================================
  // Adjustment CRUD
  // =====================================================

  @override
  Future<Either<Exception, int>> createAdjustment(
    StockAdjustment adjustment,
  ) {
    return _execute(
      () => _localDataSource.createAdjustment(adjustment),
    );
  }

  @override
  Future<Either<Exception, bool>> updateAdjustment(
    StockAdjustment adjustment,
  ) {
    return _execute(
      () => _localDataSource.updateAdjustment(adjustment),
    );
  }

  @override
  Future<Either<Exception, int>> deleteAdjustment(int id) {
    return _execute(
      () => _localDataSource.deleteAdjustment(id),
    );
  }

  @override
  Future<Either<Exception, StockAdjustment?>> getAdjustmentById(
    int id,
  ) {
    return _execute(
      () => _localDataSource.getAdjustmentById(id),
    );
  }

  @override
  Future<Either<Exception, StockAdjustment?>> getAdjustmentByNumber(
    String number,
  ) {
    return _execute(
      () => _localDataSource.getAdjustmentByNumber(number),
    );
  }

  @override
  Future<Either<Exception, List<StockAdjustment>>> getAllAdjustments() {
    return _execute(
      () => _localDataSource.getAllAdjustments(),
    );
  }

  @override
  Future<Either<Exception, List<StockAdjustment>>> getAdjustmentsByStore(
    int storeId,
  ) {
    return _execute(
      () => _localDataSource.getAdjustmentsByStore(storeId),
    );
  }

  @override
  Future<Either<Exception, List<StockAdjustment>>> getAdjustmentsByStatus(
    String status,
  ) {
    return _execute(
      () => _localDataSource.getAdjustmentsByStatus(status),
    );
  }

  @override
  Stream<List<StockAdjustment>> watchAllAdjustments() {
    return _localDataSource.watchAllAdjustments();
  }

  @override
  Stream<List<StockAdjustment>> watchAdjustmentsByStore(
    int storeId,
  ) {
    return _localDataSource.watchAdjustmentsByStore(storeId);
  }

  // =====================================================
  // Adjustment Items
  // =====================================================

  @override
  Future<Either<Exception, List<StockAdjustmentItem>>> getAdjustmentItems(
    int adjustmentId,
  ) {
    return _execute(
      () => _localDataSource.getAdjustmentItems(adjustmentId),
    );
  }

  @override
  Stream<List<StockAdjustmentItem>> watchAdjustmentItems(
    int adjustmentId,
  ) {
    return _localDataSource.watchAdjustmentItems(adjustmentId);
  }

  @override
  Future<Either<Exception, int>> addAdjustmentItem(
    StockAdjustmentItem item,
  ) {
    return _execute(
      () => _localDataSource.addAdjustmentItem(item),
    );
  }

  @override
  Future<Either<Exception, bool>> updateAdjustmentItem(
    StockAdjustmentItem item,
  ) {
    return _execute(
      () => _localDataSource.updateAdjustmentItem(item),
    );
  }

  @override
  Future<Either<Exception, int>> deleteAdjustmentItem(int itemId) {
    return _execute(
      () => _localDataSource.deleteAdjustmentItem(itemId),
    );
  }

  @override
  Future<Either<Exception, Unit>> replaceAdjustmentItems({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  }) {
    return _execute(() async {
      await _localDataSource.replaceAdjustmentItems(
        adjustmentId: adjustmentId,
        items: items,
      );

      return unit;
    });
  }

  // =====================================================
  // Workflow
  // =====================================================

  @override
  Future<Either<Exception, bool>> approveAdjustment({
    required int id,
    String? approvedBy,
  }) {
    return _execute(
      () => _localDataSource.approveAdjustment(
        id: id,
        approvedBy: approvedBy,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> applyAdjustment({
    required int id,
    String? appliedBy,
  }) {
    return _execute(
      () => _localDataSource.applyAdjustment(
        id: id,
        appliedBy: appliedBy,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> cancelAdjustment(int id) {
    return _execute(
      () => _localDataSource.cancelAdjustment(id),
    );
  }
}