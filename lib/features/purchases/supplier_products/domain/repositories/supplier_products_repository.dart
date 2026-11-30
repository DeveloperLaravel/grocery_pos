
import 'package:fpdart/fpdart.dart';

import '../entities/supplier_product.dart';


abstract class SupplierProductsRepository {
  // CRUD
  Future<Either<Exception, int>> insert(
    SupplierProduct product,
  );

  Future<Either<Exception, bool>> update(
    SupplierProduct product,
  );

  Future<Either<Exception, int>> delete(int id);

  Future<Either<Exception, int>> archive(int id);

  // Queries
  Future<Either<Exception, SupplierProduct?>> getById(int id);

  Future<Either<Exception, List<SupplierProduct>>> getBySupplier(
    int supplierId,
  );

  Future<Either<Exception, List<SupplierProduct>>> getByProduct(
    int productId,
  );

  Future<Either<Exception, List<SupplierProduct>>> getPreferredSuppliers(
    int productId,
  );

  Future<Either<Exception, List<SupplierProduct>>> getActiveProducts();

  Future<Either<Exception, List<SupplierProduct>>> searchByCode(
    String code,
  );

  // Streams
  Stream<List<SupplierProduct>> watchBySupplier(int supplierId);

  // Purchase History
  Future<Either<Exception, int>> updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  });
}