
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository_impl.dart';

@lazySingleton
class ProductStockCrudUseCases {
  final ProductStocksRepository _repository;

  ProductStockCrudUseCases(this._repository);

  Future<Either<Exception, int>> insertStock(ProductStock stock) {
    return _repository.insertStock(stock);
  }

  Future<Either<Exception, bool>> updateStock(ProductStock stock) {
    return _repository.updateStock(stock);
  }

  Future<Either<Exception, int>> deactivateStock(int id) {
    return _repository.deactivateStock(id);
  }

  Future<Either<Exception, int>> activateStock(int id) {
    return _repository.activateStock(id);
  }
}