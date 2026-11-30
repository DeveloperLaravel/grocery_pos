
import 'package:fpdart/fpdart.dart';

import '../entities/product_stock.dart';

abstract class ProductStocksRepository {
  // CRUD

  Future<Either<Exception, int>> insertStock(
    ProductStock stock,
  );

  Future<Either<Exception, bool>> updateStock(
    ProductStock stock,
  );

  Future<Either<Exception, int>> deactivateStock(int id);

  Future<Either<Exception, int>> activateStock(int id);

  // Queries

  Future<Either<Exception, List<ProductStock>>> getAllStocks();

  Future<Either<Exception, List<ProductStock>>> getActiveStocks();

  Future<Either<Exception, ProductStock?>> getStockById(int id);

  Future<Either<Exception, ProductStock?>> getProductStock({
    required int storeId,
    required int productId,
  });

  Future<Either<Exception, List<ProductStock>>> getStocksByStore(
    int storeId, {
    bool activeOnly = false,
  });

  Future<Either<Exception, List<ProductStock>>> getStocksByProduct(
    int productId, {
    bool activeOnly = false,
  });

  Future<Either<Exception, List<ProductStock>>> getLowStocks({
    int? storeId,
  });

  Future<Either<Exception, List<ProductStock>>> getOutOfStock({
    int? storeId,
  });

  // Streams

  Stream<Either<Exception, List<ProductStock>>> watchAllStocks();

  Stream<Either<Exception, List<ProductStock>>> watchActiveStocks();

  Stream<Either<Exception, List<ProductStock>>> watchStocksByStore(
    int storeId,
  );

  Stream<Either<Exception, ProductStock?>> watchProductStock({
    required int storeId,
    required int productId,
  });

  Stream<Either<Exception, List<ProductStock>>> watchLowStocks({
    int? storeId,
  });

  Stream<Either<Exception, List<ProductStock>>> watchOutOfStock({
    int? storeId,
  });

  // Statistics

  Future<Either<Exception, int>> countProductsInStore(int storeId);

  Future<Either<Exception, int>> countLowStocks({
    int? storeId,
  });

  Future<Either<Exception, int>> countOutOfStock({
    int? storeId,
  });
}
