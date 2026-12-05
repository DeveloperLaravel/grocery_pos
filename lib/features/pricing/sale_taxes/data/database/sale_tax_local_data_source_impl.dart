
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pricing/sale_taxes_dao.dart';
import '../mappers/sale_tax_mapper.dart';
import '../models/sale_tax_model.dart';
import 'sale_tax_local_data_source.dart';

@LazySingleton(as: SaleTaxLocalDataSource)
class SaleTaxLocalDataSourceImpl
    implements SaleTaxLocalDataSource {
  final SaleTaxesDao _dao;

  SaleTaxLocalDataSourceImpl(this._dao);

  @override
  Future<List<SaleTaxModel>> getBySale(int saleId) async {
    final rows = await _dao.getBySale(saleId);

    return rows.map(SaleTaxMapper.fromDb).toList();
  }

  @override
  Stream<List<SaleTaxModel>> watchBySale(int saleId) {
    return _dao.watchBySale(saleId).map(
      (rows) => rows.map(SaleTaxMapper.fromDb).toList(),
    );
  }

  @override
  Future<List<SaleTaxModel>> getByProduct(int productId) async {
    final rows = await _dao.getByProduct(productId);

    return rows.map(SaleTaxMapper.fromDb).toList();
  }

  @override
  Future<SaleTaxModel?> getById(int id) async {
    final row = await _dao.getById(id);

    return row == null ? null : SaleTaxMapper.fromDb(row);
  }

  @override
  Future<double> getTotalTax(int saleId) {
    return _dao.getTotalTax(saleId);
  }

  @override
  Future<int> insert(SaleTaxModel tax) {
    return _dao.insertTax(
      SaleTaxMapper.toCompanion(tax.toEntity()),
    );
  }

  @override
  Future<void> insertMany(List<SaleTaxModel> taxes) {
    return _dao.insertMany(
      taxes
          .map((tax) => SaleTaxMapper.toCompanion(tax.toEntity()))
          .toList(),
    );
  }

  @override
  Future<void> replaceSaleTaxes({
    required int saleId,
    required List<SaleTaxModel> taxes,
  }) {
    return _dao.replaceSaleTaxes(
      saleId: saleId,
      entries: taxes
          .map((tax) => SaleTaxMapper.toCompanion(tax.toEntity()))
          .toList(),
    );
  }

  @override
  Future<int> deleteBySale(int saleId) {
    return _dao.deleteBySale(saleId);
  }
}
