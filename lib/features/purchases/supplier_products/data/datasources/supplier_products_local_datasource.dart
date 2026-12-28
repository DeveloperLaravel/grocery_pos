import '../../../../../core/database/app_database.dart';

abstract class SupplierProductLocalDataSource {
  Future<int> insert(SupplierProductsCompanion item);

  Future<bool> update(SupplierProductsCompanion item);

  Future<int> delete(int id);

  Future<int> archive(int id);

  Future<SupplierProductDb?> getById(int id);

  Future<List<SupplierProductDb>> getBySupplier(int supplierId);

  Stream<List<SupplierProductDb>> watchBySupplier(int supplierId);

  Future<List<SupplierProductDb>> getByProduct(int productId);

  Future<List<SupplierProductDb>> getPreferredSuppliers(int productId);

  Future<List<SupplierProductDb>> getActiveProducts();

  Future<List<SupplierProductDb>> searchByCode(String code);

  Future<int> updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  });
}
