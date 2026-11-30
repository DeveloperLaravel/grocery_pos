
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_stocks_repository.dart';

@lazySingleton
class CountProductsInStoreUseCase {
  final ProductStocksRepository repository;

  CountProductsInStoreUseCase(this.repository);

  Future<Either<Exception, int>> run(int storeId) {
    return repository.countProductsInStore(storeId);
  }
}

@lazySingleton
class CountLowProductStocksUseCase {
  final ProductStocksRepository repository;

  CountLowProductStocksUseCase(this.repository);

  Future<Either<Exception, int>> run({
    int? storeId,
  }) {
    return repository.countLowStocks(storeId: storeId);
  }
}

@lazySingleton
class CountOutOfStockProductsUseCase {
  final ProductStocksRepository repository;

  CountOutOfStockProductsUseCase(this.repository);

  Future<Either<Exception, int>> run({
    int? storeId,
  }) {
    return repository.countOutOfStock(storeId: storeId);
  }
}
