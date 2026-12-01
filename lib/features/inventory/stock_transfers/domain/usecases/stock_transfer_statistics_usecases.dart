
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_transfer_repository.dart';

@lazySingleton
class CountStockTransfersUseCase {
  final StockTransfersRepository _repository;

  CountStockTransfersUseCase(this._repository);

  Future<Either<Exception, int>> run() {
    return _repository.countTransfers();
  }
}

@lazySingleton
class CountStockTransfersByStatusUseCase {
  final StockTransfersRepository _repository;

  CountStockTransfersByStatusUseCase(this._repository);

  Future<Either<Exception, int>> run(String status) {
    return _repository.countTransfersByStatus(status);
  }
}