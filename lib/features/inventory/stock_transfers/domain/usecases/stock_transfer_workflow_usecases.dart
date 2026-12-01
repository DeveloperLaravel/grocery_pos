
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_transfer_repository.dart';

@lazySingleton
class ApproveStockTransferUseCase {
  final StockTransfersRepository _repository;

  ApproveStockTransferUseCase(this._repository);

  Future<Either<Exception, Unit>> run({
    required int transferId,
    int? approvedBy,
  }) {
    return _repository.approveTransfer(
      transferId: transferId,
      approvedBy: approvedBy,
    );
  }
}

@lazySingleton
class ShipStockTransferUseCase {
  final StockTransfersRepository _repository;

  ShipStockTransferUseCase(this._repository);

  Future<Either<Exception, Unit>> run({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  }) {
    return _repository.shipTransfer(
      transferId: transferId,
      shippedBy: shippedBy,
      shippedAt: shippedAt,
    );
  }
}

@lazySingleton
class ReceiveStockTransferItemUseCase {
  final StockTransfersRepository _repository;

  ReceiveStockTransferItemUseCase(this._repository);

  Future<Either<Exception, Unit>> run({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  }) {
    return _repository.receiveTransferItem(
      itemId: itemId,
      receivedEnteredQuantity: receivedEnteredQuantity,
      receivedBy: receivedBy,
      receivedAt: receivedAt,
      note: note,
    );
  }
}

@lazySingleton
class CancelStockTransferUseCase {
  final StockTransfersRepository _repository;

  CancelStockTransferUseCase(this._repository);

  Future<Either<Exception, Unit>> run(int transferId) {
    return _repository.cancelTransfer(transferId);
  }
}