
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_transfer.dart';
import '../../domain/entities/stock_transfer_item.dart';

import '../../domain/repositories/stock_transfer_repository.dart';
import '../database/stock_transfers_local_data_source.dart';
import '../mappers/stock_transfer_mapper.dart';

@LazySingleton(as: StockTransfersRepository)
class StockTransfersRepositoryImpl
    implements StockTransfersRepository {
  final StockTransfersLocalDataSource _localDataSource;

  StockTransfersRepositoryImpl(this._localDataSource);

  // =====================================================
  // Error Handler
  // =====================================================

  Future<Either<Exception, T>> _run<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Exception catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  // =====================================================
  // Create
  // =====================================================

  @override
  Future<Either<Exception, int>> createTransfer({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
  }) {
    return _run(
      () => _localDataSource.createTransfer(
        transferNumber: transferNumber,
        fromStoreId: fromStoreId,
        toStoreId: toStoreId,
        transferDate: transferDate,
        expectedArrivalDate: expectedArrivalDate,
        note: note,
        createdBy: createdBy,
      ),
    );
  }

  // =====================================================
  // Items CRUD
  // =====================================================

  @override
  Future<Either<Exception, int>> addTransferItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    double conversionFactor = 1,
    double unitCost = 0,
    String? note,
  }) {
    return _run(
      () => _localDataSource.addTransferItem(
        transferId: transferId,
        productId: productId,
        productUnitId: productUnitId,
        unitName: unitName,
        enteredQuantity: enteredQuantity,
        conversionFactor: conversionFactor,
        unitCost: unitCost,
        note: note,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> updateTransferItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  }) {
    return _run(
      () => _localDataSource.updateTransferItem(
        itemId: itemId,
        enteredQuantity: enteredQuantity,
        unitCost: unitCost,
        note: note,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> removeTransferItem(
    int itemId,
  ) {
    return _run(
      () => _localDataSource.removeTransferItem(itemId),
    );
  }

  // =====================================================
  // Workflow
  // =====================================================

  @override
  Future<Either<Exception, Unit>> approveTransfer({
    required int transferId,
    int? approvedBy,
  }) {
    return _run(() async {
      await _localDataSource.approveTransfer(
        transferId: transferId,
        approvedBy: approvedBy,
      );
      return unit;
    });
  }

  @override
  Future<Either<Exception, Unit>> shipTransfer({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  }) {
    return _run(() async {
      await _localDataSource.shipTransfer(
        transferId: transferId,
        shippedBy: shippedBy,
        shippedAt: shippedAt,
      );
      return unit;
    });
  }

  @override
  Future<Either<Exception, Unit>> receiveTransferItem({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  }) {
    return _run(() async {
      await _localDataSource.receiveTransferItem(
        itemId: itemId,
        receivedEnteredQuantity: receivedEnteredQuantity,
        receivedBy: receivedBy,
        receivedAt: receivedAt,
        note: note,
      );
      return unit;
    });
  }

  @override
  Future<Either<Exception, Unit>> cancelTransfer(
    int transferId,
  ) {
    return _run(() async {
      await _localDataSource.cancelTransfer(transferId);
      return unit;
    });
  }

  @override
  Future<Either<Exception, bool>> deleteDraftTransfer(
    int transferId,
  ) {
    return _run(
      () => _localDataSource.deleteDraftTransfer(transferId),
    );
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<Either<Exception, List<StockTransfer>>> getAllTransfers() {
    return _run(() async {
      final models = await _localDataSource.getAllTransfers();

      return models
          .map(StockTransferMapper.toEntity)
          .toList();
    });
  }

  @override
  Future<Either<Exception, StockTransfer?>> getTransferById(
    int id,
  ) {
    return _run(() async {
      final model = await _localDataSource.getTransferById(id);

      if (model == null) return null;

      return StockTransferMapper.toEntity(model);
    });
  }

  @override
  Future<Either<Exception, StockTransfer?>> getTransferByNumber(
    String number,
  ) {
    return _run(() async {
      final model =
          await _localDataSource.getTransferByNumber(number);

      if (model == null) return null;

      return StockTransferMapper.toEntity(model);
    });
  }

  @override
  Future<Either<Exception, List<StockTransferItem>>> getTransferItems(
    int transferId,
  ) {
    return _run(() async {
      final models =
          await _localDataSource.getTransferItems(transferId);

      return models
          .map(StockTransferMapper.itemToEntity)
          .toList();
    });
  }

  @override
  Future<Either<Exception, List<StockTransfer>>> getTransfersByStatus(
    String status,
  ) {
    return _run(() async {
      final models =
          await _localDataSource.getTransfersByStatus(status);

      return models
          .map(StockTransferMapper.toEntity)
          .toList();
    });
  }

  @override
  Future<Either<Exception, List<StockTransfer>>> getTransfersByStore(
    int storeId,
  ) {
    return _run(() async {
      final models =
          await _localDataSource.getTransfersByStore(storeId);

      return models
          .map(StockTransferMapper.toEntity)
          .toList();
    });
  }

  // =====================================================
  // Watch
  // =====================================================

  @override
  Stream<List<StockTransfer>> watchAllTransfers() {
    return _localDataSource.watchAllTransfers().map(
          (models) => models
              .map(StockTransferMapper.toEntity)
              .toList(),
        );
  }

  @override
  Stream<List<StockTransfer>> watchTransfersByStatus(
    String status,
  ) {
    return _localDataSource.watchTransfersByStatus(status).map(
          (models) => models
              .map(StockTransferMapper.toEntity)
              .toList(),
        );
  }

  @override
  Stream<List<StockTransferItem>> watchTransferItems(
    int transferId,
  ) {
    return _localDataSource.watchTransferItems(transferId).map(
          (models) => models
              .map(StockTransferMapper.itemToEntity)
              .toList(),
        );
  }

  // =====================================================
  // Statistics
  // =====================================================

  @override
  Future<Either<Exception, int>> countTransfers() {
    return _run(
      () => _localDataSource.countTransfers(),
    );
  }

  @override
  Future<Either<Exception, int>> countTransfersByStatus(
    String status,
  ) {
    return _run(
      () => _localDataSource.countTransfersByStatus(status),
    );
  }
}
