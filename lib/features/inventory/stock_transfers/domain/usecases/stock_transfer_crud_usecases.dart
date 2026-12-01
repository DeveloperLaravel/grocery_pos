
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_transfer_repository.dart';

@lazySingleton
class CreateStockTransferUseCase {
  final StockTransfersRepository _repository;

  CreateStockTransferUseCase(this._repository);

  Future<Either<Exception, int>> run({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
  }) {
    return _repository.createTransfer(
      transferNumber: transferNumber,
      fromStoreId: fromStoreId,
      toStoreId: toStoreId,
      transferDate: transferDate,
      expectedArrivalDate: expectedArrivalDate,
      note: note,
      createdBy: createdBy,
    );
  }
}

@lazySingleton
class AddStockTransferItemUseCase {
  final StockTransfersRepository _repository;

  AddStockTransferItemUseCase(this._repository);

  Future<Either<Exception, int>> run({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    double conversionFactor = 1,
    double unitCost = 0,
    String? note,
  }) {
    return _repository.addTransferItem(
      transferId: transferId,
      productId: productId,
      productUnitId: productUnitId,
      unitName: unitName,
      enteredQuantity: enteredQuantity,
      conversionFactor: conversionFactor,
      unitCost: unitCost,
      note: note,
    );
  }
}

@lazySingleton
class UpdateStockTransferItemUseCase {
  final StockTransfersRepository _repository;

  UpdateStockTransferItemUseCase(this._repository);

  Future<Either<Exception, bool>> run({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  }) {
    return _repository.updateTransferItem(
      itemId: itemId,
      enteredQuantity: enteredQuantity,
      unitCost: unitCost,
      note: note,
    );
  }
}

@lazySingleton
class RemoveStockTransferItemUseCase {
  final StockTransfersRepository _repository;

  RemoveStockTransferItemUseCase(this._repository);

  Future<Either<Exception, bool>> run(int itemId) {
    return _repository.removeTransferItem(itemId);
  }
}

@lazySingleton
class DeleteDraftStockTransferUseCase {
  final StockTransfersRepository _repository;

  DeleteDraftStockTransferUseCase(this._repository);

  Future<Either<Exception, bool>> run(int transferId) {
    return _repository.deleteDraftTransfer(transferId);
  }
}