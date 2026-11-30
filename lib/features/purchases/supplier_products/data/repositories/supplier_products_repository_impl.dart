
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/supplier_product.dart';
import '../../domain/repositories/supplier_products_repository.dart';
import '../database/supplier_products_local_datasource.dart';
import '../mappers/supplier_product_mapper.dart';

@LazySingleton(as: SupplierProductsRepository)
class SupplierProductsRepositoryImpl implements SupplierProductsRepository {
  final SupplierProductLocalDataSource _localDataSource;

  SupplierProductsRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Exception, int>> insert(SupplierProduct product) {
    return _execute(() => _localDataSource.insert(
          SupplierProductMapper.toCompanion(product),
        ));
  }

  @override
  Future<Either<Exception, bool>> update(SupplierProduct product) {
    return _execute(() => _localDataSource.update(
          SupplierProductMapper.toCompanion(product),
        ));
  }

  @override
  Future<Either<Exception, int>> delete(int id) {
    return _execute(() => _localDataSource.delete(id));
  }

  @override
  Future<Either<Exception, int>> archive(int id) {
    return _execute(() => _localDataSource.archive(id));
  }

  @override
  Future<Either<Exception, SupplierProduct?>> getById(int id) {
    return _execute(() async {
      final product = await _localDataSource.getById(id);
      return product == null
          ? null
          : SupplierProductMapper.toEntity(
              SupplierProductMapper.fromDb(product),
            );
    });
  }

  @override
  Future<Either<Exception, List<SupplierProduct>>> getBySupplier(
    int supplierId,
  ) {
    return _execute(() async {
      final products = await _localDataSource.getBySupplier(supplierId);
      return SupplierProductMapper.toEntityList(
        SupplierProductMapper.fromDbList(products),
      );
    });
  }

  @override
  Future<Either<Exception, List<SupplierProduct>>> getByProduct(
    int productId,
  ) {
    return _execute(() async {
      final products = await _localDataSource.getByProduct(productId);
      return SupplierProductMapper.toEntityList(
        SupplierProductMapper.fromDbList(products),
      );
    });
  }

  @override
  Future<Either<Exception, List<SupplierProduct>>> getPreferredSuppliers(
    int productId,
  ) {
    return _execute(() async {
      final products =
          await _localDataSource.getPreferredSuppliers(productId);
      return SupplierProductMapper.toEntityList(
        SupplierProductMapper.fromDbList(products),
      );
    });
  }

  @override
  Future<Either<Exception, List<SupplierProduct>>> getActiveProducts() {
    return _execute(() async {
      final products = await _localDataSource.getActiveProducts();
      return SupplierProductMapper.toEntityList(
        SupplierProductMapper.fromDbList(products),
      );
    });
  }

  @override
  Future<Either<Exception, List<SupplierProduct>>> searchByCode(
    String code,
  ) {
    return _execute(() async {
      final products = await _localDataSource.searchByCode(code);
      return SupplierProductMapper.toEntityList(
        SupplierProductMapper.fromDbList(products),
      );
    });
  }

  @override
  Stream<List<SupplierProduct>> watchBySupplier(int supplierId) {
    return _localDataSource.watchBySupplier(supplierId).map(
          (products) => SupplierProductMapper.toEntityList(
            SupplierProductMapper.fromDbList(products),
          ),
        );
  }

  @override
  Future<Either<Exception, int>> updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  }) {
    return _execute(
      () => _localDataSource.updatePurchaseHistory(
        id: id,
        price: price,
        purchasedAt: purchasedAt,
      ),
    );
  }

  Future<Either<Exception, T>> _execute<T>(
    Future<T> Function() operation,
  ) async {
    try {
      return Right(await operation());
    } on Exception catch (error) {
      return Left(error);
    }
  }
}