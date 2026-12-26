import '../models/product_tax_model.dart';

abstract class ProductTaxesLocalDataSource {
  Future<List<ProductTaxModel>> getAll();

  Stream<List<ProductTaxModel>> watchAll();

  Future<List<ProductTaxModel>> getByProduct(int productId);

  Stream<List<ProductTaxModel>> watchByProduct(int productId);

  Future<List<ProductTaxModel>> getByTax(int taxId);

  Future<bool> hasTax(int productId, int taxId);

  Future<int> assignTax({
    required int productId,
    required int taxId,
  });

  Future<void> assignTaxes({
    required int productId,
    required List<int> taxIds,
  });

  Future<int> removeTax({
    required int productId,
    required int taxId,
  });

  Future<int> removeAllByProduct(int productId);

  Future<bool> setActive(int id, bool active);
}
