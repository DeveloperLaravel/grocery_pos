import 'package:fpdart/fpdart.dart';

import '../entities/product_tax.dart';


abstract class ProductTaxesRepository {
  Future<Either<Exception, List<ProductTax>>> getAll();

  Stream<List<ProductTax>> watchAll();

  Future<Either<Exception, List<ProductTax>>> getByProduct(
    int productId,
  );

  Stream<List<ProductTax>> watchByProduct(int productId);

  Future<Either<Exception, List<ProductTax>>> getByTax(
    int taxId,
  );

  Future<Either<Exception, bool>> hasTax(
    int productId,
    int taxId,
  );

  Future<Either<Exception, int>> assignTax({
    required int productId,
    required int taxId,
  });

  Future<Either<Exception, Unit>> assignTaxes({
    required int productId,
    required List<int> taxIds,
  });

  Future<Either<Exception, int>> removeTax({
    required int productId,
    required int taxId,
  });

  Future<Either<Exception, int>> removeAllByProduct(
    int productId,
  );

  Future<Either<Exception, bool>> setActive(
    int id,
    bool active,
  );
}