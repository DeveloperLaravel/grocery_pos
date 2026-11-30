
import '../models/product_stock_model.dart';

abstract class ProductStocksLocalDataSource {
  // CRUD

  Future<int> insertStock(ProductStockModel stock);

  Future<bool> updateStock(ProductStockModel stock);

  Future<int> deactivateStock(int id);

  Future<int> activateStock(int id);

  // Queries

  Future<List<ProductStockModel>> getAllStocks();

  Future<List<ProductStockModel>> getActiveStocks();

  Future<ProductStockModel?> getStockById(int id);

  Future<ProductStockModel?> getProductStock({
    required int storeId,
    required int productId,
  });

  Future<List<ProductStockModel>> getStocksByStore(
    int storeId, {
    bool activeOnly = false,
  });

  Future<List<ProductStockModel>> getStocksByProduct(
    int productId, {
    bool activeOnly = false,
  });

  Future<List<ProductStockModel>> getLowStocks({
    int? storeId,
  });

  Future<List<ProductStockModel>> getOutOfStock({
    int? storeId,
  });

  // Streams

  Stream<List<ProductStockModel>> watchAllStocks();

  Stream<List<ProductStockModel>> watchActiveStocks();

  Stream<List<ProductStockModel>> watchStocksByStore(int storeId);

  Stream<ProductStockModel?> watchProductStock({
    required int storeId,
    required int productId,
  });

  Stream<List<ProductStockModel>> watchLowStocks({
    int? storeId,
  });

  Stream<List<ProductStockModel>> watchOutOfStock({
    int? storeId,
  });

  // Statistics

  Future<int> countProductsInStore(int storeId);

  Future<int> countLowStocks({
    int? storeId,
  });

  Future<int> countOutOfStock({
    int? storeId,
  });
}
