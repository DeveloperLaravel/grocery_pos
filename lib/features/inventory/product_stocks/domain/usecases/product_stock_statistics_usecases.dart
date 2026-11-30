
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_stocks_repository_impl.dart';


@lazySingleton
class ProductStockStatisticsUseCases {
  final ProductStocksRepository _repository;

  ProductStockStatisticsUseCases(this._repository);

  Future<Either<Exception, int>> countProductsInStore(
    int storeId,
  ) {
    return _repository.countProductsInStore(storeId);
  }

  Future<Either<Exception, int>> countLowStocks({
    int? storeId,
  }) {
    return _repository.countLowStocks(storeId: storeId);
  }

  Future<Either<Exception, int>> countOutOfStock({
    int? storeId,
  }) {
    return _repository.countOutOfStock(storeId: storeId);
  }
}