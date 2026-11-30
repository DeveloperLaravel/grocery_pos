
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/supplier_product.dart';
import '../../domain/repositories/supplier_products_repository.dart';

@lazySingleton
class SupplierProductCrudUseCases {
  final SupplierProductsRepository _repository;

  SupplierProductCrudUseCases(this._repository);

  Future<Either<Exception, int>> insert(
    SupplierProduct product,
  ) {
    return _repository.insert(product);
  }

  Future<Either<Exception, bool>> update(
    SupplierProduct product,
  ) {
    return _repository.update(product);
  }

  Future<Either<Exception, int>> delete(int id) {
    return _repository.delete(id);
  }

  Future<Either<Exception, int>> archive(int id) {
    return _repository.archive(id);
  }
}
