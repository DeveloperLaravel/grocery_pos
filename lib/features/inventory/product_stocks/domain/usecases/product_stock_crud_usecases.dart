
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_stock.dart';

@lazySingleton
class InsertProductStockUseCase {
  final ProductStocksRepository repository;

  InsertProductStockUseCase(this.repository);

  Future<Either<Exception, int>> run(ProductStock stock) {
    return repository.insertStock(stock);
  }
}

@lazySingleton
class UpdateProductStockUseCase {
  final ProductStocksRepository repository;

  UpdateProductStockUseCase(this.repository);

  Future<Either<Exception, bool>> run(ProductStock stock) {
    return repository.updateStock(stock);
  }
}

@lazySingleton
class DeactivateProductStockUseCase {
  final ProductStocksRepository repository;

  DeactivateProductStockUseCase(this.repository);

  Future<Either<Exception, int>> run(int id) {
    return repository.deactivateStock(id);
  }
}

@lazySingleton
class ActivateProductStockUseCase {
  final ProductStocksRepository repository;

  ActivateProductStockUseCase(this.repository);

  Future<Either<Exception, int>> run(int id) {
    return repository.activateStock(id);
  }
}
