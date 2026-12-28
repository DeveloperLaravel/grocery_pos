import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/pricing/taxes_dao.dart';

import '../mappers/tax_mapper.dart';
import '../models/tax_model.dart';
import 'taxes_local_data_source.dart';

@LazySingleton(as: TaxesLocalDataSource)
class TaxesLocalDataSourceImpl implements TaxesLocalDataSource {
  final TaxesDao _dao;

  TaxesLocalDataSourceImpl(this._dao);

  @override
  Future<List<TaxModel>> getAllTaxes() async {
    final rows = await _dao.getAllTaxes();
    return rows.map(TaxMapper.fromDb).toList();
  }

  @override
  Stream<List<TaxModel>> watchAllTaxes() {
    return _dao.watchAllTaxes().map(
          (rows) => rows.map(TaxMapper.fromDb).toList(),
        );
  }

  @override
  Future<List<TaxModel>> getActiveTaxes() async {
    final rows = await _dao.getActiveTaxes();
    return rows.map(TaxMapper.fromDb).toList();
  }

  @override
  Stream<List<TaxModel>> watchActiveTaxes() {
    return _dao.watchActiveTaxes().map(
          (rows) => rows.map(TaxMapper.fromDb).toList(),
        );
  }

  @override
  Future<TaxModel?> getTaxById(int id) async {
    final row = await _dao.getTaxById(id);
    return row == null ? null : TaxMapper.fromDb(row);
  }

  @override
  Future<TaxModel?> getTaxByCode(String code) async {
    final row = await _dao.getTaxByCode(code);
    return row == null ? null : TaxMapper.fromDb(row);
  }

  @override
  Future<TaxModel?> getDefaultTax() async {
    final row = await _dao.getDefaultTax();
    return row == null ? null : TaxMapper.fromDb(row);
  }

  @override
  Future<List<TaxModel>> searchTaxes(String query) async {
    final rows = await _dao.searchTaxes(query);
    return rows.map(TaxMapper.fromDb).toList();
  }

  @override
  Future<int> createTax(TaxModel model) {
    return _dao.insertTax(
      TaxMapper.toCompanion(model),
    );
  }

  @override
  Future<bool> updateTax(int id, TaxModel model) {
    return _dao.updateTax(
      id,
      TaxMapper.toCompanion(model),
    );
  }

  @override
  Future<bool> setTaxActive(int id, bool active) {
    return _dao.setTaxActive(id, active);
  }

  @override
  Future<int> deleteTax(int id) {
    return _dao.deleteTax(id);
  }
}
