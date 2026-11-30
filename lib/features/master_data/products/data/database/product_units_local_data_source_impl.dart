import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/master_data/products/product_units_dao.dart';

import '../../../../../core/database/app_database.dart';
import 'product_units_local_data_source.dart';

@LazySingleton(as: ProductUnitsLocalDataSource)
class ProductUnitsLocalDataSourceImpl
    implements ProductUnitsLocalDataSource {
  final ProductUnitsDao _dao;

  ProductUnitsLocalDataSourceImpl(this._dao);

  @override
  Future<List<ProductUnitDb>> getProductUnits(int productId) {
    return _dao.getProductUnits(productId);
  }

  @override
  Stream<List<ProductUnitDb>> watchProductUnits(int productId) {
    return _dao.watchProductUnits(productId);
  }

  @override
  Future<ProductUnitDb?> getUnitById(int id) {
    return _dao.getUnitById(id);
  }

  @override
  Future<int> insertProductUnit(ProductUnitsCompanion entry) {
    return _dao.insertProductUnit(entry);
  }

  @override
  Future<bool> updateProductUnit(
    int id,
    ProductUnitsCompanion entry,
  ) {
    return _dao.updateProductUnit(id, entry);
  }

  @override
  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  }) {
    return _dao.setBaseUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  }) {
    return _dao.setDefaultUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<bool> toggleProductUnit({
    required int id,
    required bool isActive,
  }) {
    return _dao.toggleProductUnit(
      id: id,
      isActive: isActive,
    );
  }

  @override
  Future<int> deleteProductUnit(int id) {
    return _dao.deleteProductUnit(id);
  }
}