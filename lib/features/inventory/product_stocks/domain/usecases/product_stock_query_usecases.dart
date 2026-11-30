
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository_impl.dart';

@lazySingleton
class ProductStockQueryUseCases {
  final ProductStocksRepository _repository;

  ProductStockQueryUseCases(this._repository);

  // =====================================================
  // Basic Queries
  // =====================================================

  Future<Either<Exception, List<ProductStock>>> getAllStocks() {
    return _repository.getAllStocks();
  }

  Future<Either<Exception, List<ProductStock>>> getActiveStocks() {
    return _repository.getActiveStocks();
  }

  Future<Either<Exception, ProductStock?>> getStockById(int id) {
    return _repository.getStockById(id);
  }

  Future<Either<Exception, ProductStock?>> getProductStock({
    required int storeId,
    required int productId,
  }) {
    return _repository.getProductStock(
      storeId: storeId,
      productId: productId,
    );
  }

  // =====================================================
  // Filter Queries
  // =====================================================

  Future<Either<Exception, List<ProductStock>>> getStocksByStore(
    int storeId, {
    bool activeOnly = false,
  }) {
    return _repository.getStocksByStore(
      storeId,
      activeOnly: activeOnly,
    );
  }

  Future<Either<Exception, List<ProductStock>>> getStocksByProduct(
    int productId, {
    bool activeOnly = false,
  }) {
    return _repository.getStocksByProduct(
      productId,
      activeOnly: activeOnly,
    );
  }

  // =====================================================
  // Stock Alerts
  // =====================================================

  Future<Either<Exception, List<ProductStock>>> getLowStocks({
    int? storeId,
  }) {
    return _repository.getLowStocks(storeId: storeId);
  }

  Future<Either<Exception, List<ProductStock>>> getOutOfStock({
    int? storeId,
  }) {
    return _repository.getOutOfStock(storeId: storeId);
  }

  // =====================================================
  // Streams
  // =====================================================

  Stream<Either<Exception, List<ProductStock>>> watchAllStocks() {
    return _repository.watchAllStocks();
  }

  Stream<Either<Exception, List<ProductStock>>> watchActiveStocks() {
    return _repository.watchActiveStocks();
  }

  Stream<Either<Exception, List<ProductStock>>> watchStocksByStore(
    int storeId,
  ) {
    return _repository.watchStocksByStore(storeId);
  }

  Stream<Either<Exception, ProductStock?>> watchProductStock({
    required int storeId,
    required int productId,
  }) {
    return _repository.watchProductStock(
      storeId: storeId,
      productId: productId,
    );
  }

  Stream<Either<Exception, List<ProductStock>>> watchLowStocks({
    int? storeId,
  }) {
    return _repository.watchLowStocks(storeId: storeId);
  }

  Stream<Either<Exception, List<ProductStock>>> watchOutOfStock({
    int? storeId,
  }) {
    return _repository.watchOutOfStock(storeId: storeId);
  }
}