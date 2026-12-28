import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/pricing/product_taxes_dao.dart';

import '../mappers/product_tax_mapper.dart';
import '../models/product_tax_model.dart';
import 'product_taxes_local_data_source.dart';

@LazySingleton(as: ProductTaxesLocalDataSource)
class ProductTaxesLocalDataSourceImpl implements ProductTaxesLocalDataSource {
  final ProductTaxesDao _dao;

  ProductTaxesLocalDataSourceImpl(this._dao);

  @override
  Future<List<ProductTaxModel>> getAll() async {
    final rows = await _dao.getAll();
    return rows.map(ProductTaxMapper.fromDb).toList();
  }

  @override
  Stream<List<ProductTaxModel>> watchAll() {
    return _dao.watchAll().map(
          (rows) => rows.map(ProductTaxMapper.fromDb).toList(),
        );
  }

  @override
  Future<List<ProductTaxModel>> getByProduct(int productId) async {
    final rows = await _dao.getByProduct(productId);
    return rows.map(ProductTaxMapper.fromDb).toList();
  }

  @override
  Stream<List<ProductTaxModel>> watchByProduct(int productId) {
    return _dao.watchByProduct(productId).map(
          (rows) => rows.map(ProductTaxMapper.fromDb).toList(),
        );
  }

  @override
  Future<List<ProductTaxModel>> getByTax(int taxId) async {
    final rows = await _dao.getByTax(taxId);
    return rows.map(ProductTaxMapper.fromDb).toList();
  }

  @override
  Future<bool> hasTax(int productId, int taxId) {
    return _dao.hasTax(productId, taxId);
  }

  @override
  Future<int> assignTax({
    required int productId,
    required int taxId,
  }) {
    return _dao.assignTax(
      productId: productId,
      taxId: taxId,
    );
  }

  @override
  Future<void> assignTaxes({
    required int productId,
    required List<int> taxIds,
  }) {
    return _dao.assignTaxes(
      productId: productId,
      taxIds: taxIds,
    );
  }

  @override
  Future<int> removeTax({
    required int productId,
    required int taxId,
  }) {
    return _dao.removeTax(
      productId: productId,
      taxId: taxId,
    );
  }

  @override
  Future<int> removeAllByProduct(int productId) {
    return _dao.removeAllByProduct(productId);
  }

  @override
  Future<bool> setActive(int id, bool active) {
    return _dao.setActive(id, active);
  }
}
