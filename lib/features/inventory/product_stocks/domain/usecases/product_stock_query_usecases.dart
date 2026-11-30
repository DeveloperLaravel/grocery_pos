
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository.dart';

@lazySingleton
class GetAllProductStocksUseCase {
  final ProductStocksRepository repository;

  GetAllProductStocksUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run() {
    return repository.getAllStocks();
  }
}

@lazySingleton
class GetActiveProductStocksUseCase {
  final ProductStocksRepository repository;

  GetActiveProductStocksUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run() {
    return repository.getActiveStocks();
  }
}

@lazySingleton
class GetProductStockByIdUseCase {
  final ProductStocksRepository repository;

  GetProductStockByIdUseCase(this.repository);

  Future<Either<Exception, ProductStock?>> run(int id) {
    return repository.getStockById(id);
  }
}

@lazySingleton
class GetProductStockUseCase {
  final ProductStocksRepository repository;

  GetProductStockUseCase(this.repository);

  Future<Either<Exception, ProductStock?>> run({
    required int storeId,
    required int productId,
  }) {
    return repository.getProductStock(
      storeId: storeId,
      productId: productId,
    );
  }
}

@lazySingleton
class GetStocksByStoreUseCase {
  final ProductStocksRepository repository;

  GetStocksByStoreUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run(
    int storeId, {
    bool activeOnly = false,
  }) {
    return repository.getStocksByStore(
      storeId,
      activeOnly: activeOnly,
    );
  }
}

@lazySingleton
class GetStocksByProductUseCase {
  final ProductStocksRepository repository;

  GetStocksByProductUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run(
    int productId, {
    bool activeOnly = false,
  }) {
    return repository.getStocksByProduct(
      productId,
      activeOnly: activeOnly,
    );
  }
}

@lazySingleton
class GetLowProductStocksUseCase {
  final ProductStocksRepository repository;

  GetLowProductStocksUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run({
    int? storeId,
  }) {
    return repository.getLowStocks(storeId: storeId);
  }
}

@lazySingleton
class GetOutOfStockProductsUseCase {
  final ProductStocksRepository repository;

  GetOutOfStockProductsUseCase(this.repository);

  Future<Either<Exception, List<ProductStock>>> run({
    int? storeId,
  }) {
    return repository.getOutOfStock(storeId: storeId);
  }
}

// Streams

@lazySingleton
class WatchAllProductStocksUseCase {
  final ProductStocksRepository repository;

  WatchAllProductStocksUseCase(this.repository);

  Stream<Either<Exception, List<ProductStock>>> run() {
    return repository.watchAllStocks();
  }
}

@lazySingleton
class WatchActiveProductStocksUseCase {
  final ProductStocksRepository repository;

  WatchActiveProductStocksUseCase(this.repository);

  Stream<Either<Exception, List<ProductStock>>> run() {
    return repository.watchActiveStocks();
  }
}

@lazySingleton
class WatchStocksByStoreUseCase {
  final ProductStocksRepository repository;

  WatchStocksByStoreUseCase(this.repository);

  Stream<Either<Exception, List<ProductStock>>> run(int storeId) {
    return repository.watchStocksByStore(storeId);
  }
}

@lazySingleton
class WatchProductStockUseCase {
  final ProductStocksRepository repository;

  WatchProductStockUseCase(this.repository);

  Stream<Either<Exception, ProductStock?>> run({
    required int storeId,
    required int productId,
  }) {
    return repository.watchProductStock(
      storeId: storeId,
      productId: productId,
    );
  }
}

@lazySingleton
class WatchLowProductStocksUseCase {
  final ProductStocksRepository repository;

  WatchLowProductStocksUseCase(this.repository);

  Stream<Either<Exception, List<ProductStock>>> run({
    int? storeId,
  }) {
    return repository.watchLowStocks(storeId: storeId);
  }
}

@lazySingleton
class WatchOutOfStockProductsUseCase {
  final ProductStocksRepository repository;

  WatchOutOfStockProductsUseCase(this.repository);

  Stream<Either<Exception, List<ProductStock>>> run({
    int? storeId,
  }) {
    return repository.watchOutOfStock(storeId: storeId);
  }
}
