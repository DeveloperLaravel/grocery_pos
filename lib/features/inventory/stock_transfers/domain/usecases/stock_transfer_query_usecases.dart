
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/stock_transfer.dart';
import '../entities/stock_transfer_item.dart';
import '../repositories/stock_transfer_repository.dart';

@lazySingleton
class GetAllStockTransfersUseCase {
  final StockTransfersRepository _repository;

  GetAllStockTransfersUseCase(this._repository);

  Future<Either<Exception, List<StockTransfer>>> run() {
    return _repository.getAllTransfers();
  }
}

@lazySingleton
class GetStockTransferByIdUseCase {
  final StockTransfersRepository _repository;

  GetStockTransferByIdUseCase(this._repository);

  Future<Either<Exception, StockTransfer?>> run(int id) {
    return _repository.getTransferById(id);
  }
}

@lazySingleton
class GetStockTransferByNumberUseCase {
  final StockTransfersRepository _repository;

  GetStockTransferByNumberUseCase(this._repository);

  Future<Either<Exception, StockTransfer?>> run(String number) {
    return _repository.getTransferByNumber(number);
  }
}

@lazySingleton
class GetStockTransferItemsUseCase {
  final StockTransfersRepository _repository;

  GetStockTransferItemsUseCase(this._repository);

  Future<Either<Exception, List<StockTransferItem>>> run(
    int transferId,
  ) {
    return _repository.getTransferItems(transferId);
  }
}

@lazySingleton
class GetStockTransfersByStatusUseCase {
  final StockTransfersRepository _repository;

  GetStockTransfersByStatusUseCase(this._repository);

  Future<Either<Exception, List<StockTransfer>>> run(
    String status,
  ) {
    return _repository.getTransfersByStatus(status);
  }
}

@lazySingleton
class GetStockTransfersByStoreUseCase {
  final StockTransfersRepository _repository;

  GetStockTransfersByStoreUseCase(this._repository);

  Future<Either<Exception, List<StockTransfer>>> run(
    int storeId,
  ) {
    return _repository.getTransfersByStore(storeId);
  }
}

@lazySingleton
class WatchAllStockTransfersUseCase {
  final StockTransfersRepository _repository;

  WatchAllStockTransfersUseCase(this._repository);

  Stream<List<StockTransfer>> run() {
    return _repository.watchAllTransfers();
  }
}

@lazySingleton
class WatchStockTransfersByStatusUseCase {
  final StockTransfersRepository _repository;

  WatchStockTransfersByStatusUseCase(this._repository);

  Stream<List<StockTransfer>> run(String status) {
    return _repository.watchTransfersByStatus(status);
  }
}

@lazySingleton
class WatchStockTransferItemsUseCase {
  final StockTransfersRepository _repository;

  WatchStockTransferItemsUseCase(this._repository);

  Stream<List<StockTransferItem>> run(int transferId) {
    return _repository.watchTransferItems(transferId);
  }
}