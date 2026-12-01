import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/inventory/product_stocks_dao.dart';
import '../mappers/product_stock_mapper.dart';
import '../models/product_stock_model.dart';
import 'product_stocks_local_data_source.dart';

@LazySingleton(as: ProductStocksLocalDataSource)
class ProductStocksLocalDataSourceImpl
    implements ProductStocksLocalDataSource {
  final AppDatabase _database;

  ProductStocksLocalDataSourceImpl(this._database);

  ProductStocksDao get _dao => _database.productStocksDao;

  @override
  Future<int> insertStock(ProductStockModel stock) {
    return _dao.insertStock(ProductStockMapper.toCompanion(stock));
  }

  @override
  Future<bool> updateStock(ProductStockModel stock) {
    return _dao.updateStock(
      ProductStockDb(
        id: stock.id,
        storeId: stock.storeId,
        productId: stock.productId,
        quantity: stock.quantity,
        reservedQuantity: stock.reservedQuantity,
        availableQuantity: stock.availableQuantity,
        minStock: stock.minStock,
        maxStock: stock.maxStock,
        averageCost: stock.averageCost,
        totalCost: stock.totalCost,
        isActive: stock.isActive,
        lastMovementAt: stock.lastMovementAt,
        createdAt: stock.createdAt,
        updatedAt: stock.updatedAt,
      ),
    );
  }

  @override
  Future<int> deactivateStock(int id) => _dao.deactivateStock(id);

  @override
  Future<int> activateStock(int id) => _dao.activateStock(id);

  @override
  Future<List<ProductStockModel>> getAllStocks() async {
    final stocks = await _dao.getAllStocks();
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Future<List<ProductStockModel>> getActiveStocks() async {
    final stocks = await _dao.getActiveStocks();
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Future<ProductStockModel?> getStockById(int id) async {
    final stock = await _dao.getStockById(id);
    return stock == null ? null : ProductStockMapper.fromDb(stock);
  }

  @override
  Future<ProductStockModel?> getProductStock({
    required int storeId,
    required int productId,
  }) async {
    final stock = await _dao.getProductStock(
      storeId: storeId,
      productId: productId,
    );
    return stock == null ? null : ProductStockMapper.fromDb(stock);
  }

  @override
  Future<List<ProductStockModel>> getStocksByStore(
    int storeId, {
    bool activeOnly = false,
  }) async {
    final stocks = await _dao.getStocksByStore(
      storeId,
      activeOnly: activeOnly,
    );
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Future<List<ProductStockModel>> getStocksByProduct(
    int productId, {
    bool activeOnly = false,
  }) async {
    final stocks = await _dao.getStocksByProduct(
      productId,
      activeOnly: activeOnly,
    );
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Future<List<ProductStockModel>> getLowStocks({int? storeId}) async {
    final stocks = await _dao.getLowStocks(storeId: storeId);
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Future<List<ProductStockModel>> getOutOfStock({int? storeId}) async {
    final stocks = await _dao.getOutOfStock(storeId: storeId);
    return stocks.map(ProductStockMapper.fromDb).toList();
  }

  @override
  Stream<List<ProductStockModel>> watchAllStocks() {
    return _dao.watchAllStocks().map(
          (stocks) => stocks.map(ProductStockMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<ProductStockModel>> watchActiveStocks() {
    return _dao.watchActiveStocks().map(
          (stocks) => stocks.map(ProductStockMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<ProductStockModel>> watchStocksByStore(int storeId) {
    return _dao.watchStocksByStore(storeId).map(
          (stocks) => stocks.map(ProductStockMapper.fromDb).toList(),
        );
  }

  @override
  Stream<ProductStockModel?> watchProductStock({
    required int storeId,
    required int productId,
  }) {
    return _dao
        .watchProductStock(storeId: storeId, productId: productId)
        .map(
          (stock) =>
              stock == null ? null : ProductStockMapper.fromDb(stock),
        );
  }

  @override
  Stream<List<ProductStockModel>> watchLowStocks({int? storeId}) {
    return _dao.watchLowStocks(storeId: storeId).map(
          (stocks) => stocks.map(ProductStockMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<ProductStockModel>> watchOutOfStock({int? storeId}) {
    return _dao.watchOutOfStock(storeId: storeId).map(
          (stocks) => stocks.map(ProductStockMapper.fromDb).toList(),
        );
  }

  @override
  Future<int> countProductsInStore(int storeId) {
    return _dao.countProductsInStore(storeId);
  }

  @override
  Future<int> countLowStocks({int? storeId}) {
    return _dao.countLowStocks(storeId: storeId);
  }

  @override
  Future<int> countOutOfStock({int? storeId}) {
    return _dao.countOutOfStock(storeId: storeId);
  }
}
