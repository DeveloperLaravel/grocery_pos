
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/supplier_product.dart';
import '../../domain/repositories/supplier_products_repository.dart';

@lazySingleton
class SupplierProductQueryUseCases {
  final SupplierProductsRepository _repository;

  SupplierProductQueryUseCases(this._repository);

  Future<Either<Exception, SupplierProduct?>> getById(int id) {
    return _repository.getById(id);
  }

  Future<Either<Exception, List<SupplierProduct>>> getBySupplier(
    int supplierId,
  ) {
    return _repository.getBySupplier(supplierId);
  }

  Future<Either<Exception, List<SupplierProduct>>> getByProduct(
    int productId,
  ) {
    return _repository.getByProduct(productId);
  }

  Future<Either<Exception, List<SupplierProduct>>> getPreferredSuppliers(
    int productId,
  ) {
    return _repository.getPreferredSuppliers(productId);
  }

  Future<Either<Exception, List<SupplierProduct>>> getActiveProducts() {
    return _repository.getActiveProducts();
  }

  Future<Either<Exception, List<SupplierProduct>>> searchByCode(
    String code,
  ) {
    return _repository.searchByCode(code);
  }

  Stream<List<SupplierProduct>> watchBySupplier(int supplierId) {
    return _repository.watchBySupplier(supplierId);
  }
}
