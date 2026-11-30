
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/purchases/supplier_products_dao.dart';
import 'supplier_products_local_datasource.dart';

@LazySingleton(as: SupplierProductLocalDataSource)
class SupplierProductLocalDataSourceImpl
    implements SupplierProductLocalDataSource {
  final SupplierProductsDao _dao;

  SupplierProductLocalDataSourceImpl(AppDatabase database)
      : _dao = database.supplierProductsDao;

  // =====================================================
  // CRUD
  // =====================================================

  @override
  Future<int> insert(SupplierProductsCompanion item) {
    return _dao.insertSupplierProduct(item);
  }

  @override
  Future<bool> update(SupplierProductsCompanion item) {
    return _dao.updateSupplierProduct(item);
  }

  @override
  Future<int> delete(int id) {
    return _dao.deleteSupplierProduct(id);
  }

  @override
  Future<int> archive(int id) {
    return _dao.archive(id);
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<SupplierProductDb?> getById(int id) {
    return _dao.getById(id);
  }

  @override
  Future<List<SupplierProductDb>> getBySupplier(int supplierId) {
    return _dao.getBySupplier(supplierId);
  }

  @override
  Stream<List<SupplierProductDb>> watchBySupplier(int supplierId) {
    return _dao.watchBySupplier(supplierId);
  }

  @override
  Future<List<SupplierProductDb>> getByProduct(int productId) {
    return _dao.getByProduct(productId);
  }

  @override
  Future<List<SupplierProductDb>> getPreferredSuppliers(int productId) {
    return _dao.getPreferredSuppliers(productId);
  }

  @override
  Future<List<SupplierProductDb>> getActiveProducts() {
    return _dao.getActiveProducts();
  }

  // =====================================================
  // Search
  // =====================================================

  @override
  Future<List<SupplierProductDb>> searchByCode(String code) {
    return _dao.searchSupplierProductCode(code);
  }

  // =====================================================
  // Purchase History
  // =====================================================

  @override
  Future<int> updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  }) {
    return _dao.updatePurchaseHistory(
      id: id,
      price: price,
      purchasedAt: purchasedAt,
    );
  }
}
