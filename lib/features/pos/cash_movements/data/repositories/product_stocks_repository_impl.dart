
import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_stock.dart';

import '../../domain/repositories/product_stocks_repository_impl.dart';
import '../database/product_stocks_local_data_source.dart';
import '../mappers/product_stock_mapper.dart';

@LazySingleton(as: ProductStocksRepository)
class ProductStocksRepositoryImpl
    implements ProductStocksRepository {
  final ProductStocksLocalDataSource _localDataSource;

  ProductStocksRepositoryImpl(this._localDataSource);

  // Error handling

  Future<Either<Exception, T>> _handle<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Exception catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  Stream<Either<Exception, T>> _handleStream<T>(
    Stream<T> stream,
  ) {
    return stream.transform(
      StreamTransformer<T, Either<Exception, T>>.fromHandlers(
        handleData: (data, sink) {
          sink.add(Right(data));
        },
        handleError: (error, stackTrace, sink) {
          sink.add(
            Left(
              error is Exception
                  ? error
                  : Exception(error.toString()),
            ),
          );
        },
      ),
    );
  }

  List<ProductStock> _toEntities(
    List<dynamic> models,
  ) {
    return models
        .map(
          (model) => ProductStockMapper.toEntity(model),
        )
        .toList();
  }

  // CRUD

  @override
  Future<Either<Exception, int>> insertStock(
    ProductStock stock,
  ) {
    return _handle(
      () => _localDataSource.insertStock(
        ProductStockMapper.fromEntity(stock),
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> updateStock(
    ProductStock stock,
  ) {
    return _handle(
      () => _localDataSource.updateStock(
        ProductStockMapper.fromEntity(stock),
      ),
    );
  }

  @override
  Future<Either<Exception, int>> deactivateStock(int id) {
    return _handle(
      () => _localDataSource.deactivateStock(id),
    );
  }

  @override
  Future<Either<Exception, int>> activateStock(int id) {
    return _handle(
      () => _localDataSource.activateStock(id),
    );
  }

  // Queries

  @override
  Future<Either<Exception, List<ProductStock>>> getAllStocks() {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getAllStocks(),
      ),
    );
  }

  @override
  Future<Either<Exception, List<ProductStock>>> getActiveStocks() {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getActiveStocks(),
      ),
    );
  }

  @override
  Future<Either<Exception, ProductStock?>> getStockById(int id) {
    return _handle(
      () async {
        final model = await _localDataSource.getStockById(id);

        return model == null
            ? null
            : ProductStockMapper.toEntity(model);
      },
    );
  }

  @override
  Future<Either<Exception, ProductStock?>> getProductStock({
    required int storeId,
    required int productId,
  }) {
    return _handle(
      () async {
        final model = await _localDataSource.getProductStock(
          storeId: storeId,
          productId: productId,
        );

        return model == null
            ? null
            : ProductStockMapper.toEntity(model);
      },
    );
  }

  @override
  Future<Either<Exception, List<ProductStock>>> getStocksByStore(
    int storeId, {
    bool activeOnly = false,
  }) {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getStocksByStore(
          storeId,
          activeOnly: activeOnly,
        ),
      ),
    );
  }

  @override
  Future<Either<Exception, List<ProductStock>>> getStocksByProduct(
    int productId, {
    bool activeOnly = false,
  }) {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getStocksByProduct(
          productId,
          activeOnly: activeOnly,
        ),
      ),
    );
  }

  @override
  Future<Either<Exception, List<ProductStock>>> getLowStocks({
    int? storeId,
  }) {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getLowStocks(
          storeId: storeId,
        ),
      ),
    );
  }

  @override
  Future<Either<Exception, List<ProductStock>>> getOutOfStock({
    int? storeId,
  }) {
    return _handle(
      () async => _toEntities(
        await _localDataSource.getOutOfStock(
          storeId: storeId,
        ),
      ),
    );
  }

  // Streams

  @override
  Stream<Either<Exception, List<ProductStock>>> watchAllStocks() {
    return _handleStream(
      _localDataSource.watchAllStocks().map(_toEntities),
    );
  }

  @override
  Stream<Either<Exception, List<ProductStock>>> watchActiveStocks() {
    return _handleStream(
      _localDataSource.watchActiveStocks().map(_toEntities),
    );
  }

  @override
  Stream<Either<Exception, List<ProductStock>>> watchStocksByStore(
    int storeId,
  ) {
    return _handleStream(
      _localDataSource.watchStocksByStore(storeId).map(_toEntities),
    );
  }

  @override
  Stream<Either<Exception, ProductStock?>> watchProductStock({
    required int storeId,
    required int productId,
  }) {
    return _handleStream(
      _localDataSource
          .watchProductStock(
            storeId: storeId,
            productId: productId,
          )
          .map(
            (model) => model == null
                ? null
                : ProductStockMapper.toEntity(model),
          ),
    );
  }

  @override
  Stream<Either<Exception, List<ProductStock>>> watchLowStocks({
    int? storeId,
  }) {
    return _handleStream(
      _localDataSource.watchLowStocks(storeId: storeId).map(_toEntities),
    );
  }

  @override
  Stream<Either<Exception, List<ProductStock>>> watchOutOfStock({
    int? storeId,
  }) {
    return _handleStream(
      _localDataSource
          .watchOutOfStock(storeId: storeId)
          .map(_toEntities),
    );
  }

  // Statistics

  @override
  Future<Either<Exception, int>> countProductsInStore(int storeId) {
    return _handle(
      () => _localDataSource.countProductsInStore(storeId),
    );
  }

  @override
  Future<Either<Exception, int>> countLowStocks({
    int? storeId,
  }) {
    return _handle(
      () => _localDataSource.countLowStocks(storeId: storeId),
    );
  }

  @override
  Future<Either<Exception, int>> countOutOfStock({
    int? storeId,
  }) {
    return _handle(
      () => _localDataSource.countOutOfStock(storeId: storeId),
    );
  }
}
