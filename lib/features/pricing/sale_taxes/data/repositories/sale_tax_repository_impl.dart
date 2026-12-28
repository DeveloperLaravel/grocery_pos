import 'package:injectable/injectable.dart';

import '../../domain/entities/sale_tax.dart';
import '../../domain/repositories/sale_tax_repository.dart';
import '../datasources/sale_tax_local_data_source.dart';
import '../models/sale_tax_model.dart';

@LazySingleton(as: SaleTaxRepository)
class SaleTaxRepositoryImpl implements SaleTaxRepository {
  final SaleTaxLocalDataSource _localDataSource;

  SaleTaxRepositoryImpl(this._localDataSource);

  @override
  Future<List<SaleTax>> getBySale(int saleId) async {
    final result = await _localDataSource.getBySale(saleId);
    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Stream<List<SaleTax>> watchBySale(int saleId) {
    return _localDataSource.watchBySale(saleId).map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<List<SaleTax>> getByProduct(int productId) async {
    final result = await _localDataSource.getByProduct(productId);
    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<SaleTax?> getById(int id) async {
    final result = await _localDataSource.getById(id);
    return result?.toEntity();
  }

  @override
  Future<double> getTotalTax(int saleId) {
    return _localDataSource.getTotalTax(saleId);
  }

  @override
  Future<int> insert(SaleTax tax) {
    return _localDataSource.insert(
      SaleTaxModel.fromEntity(tax),
    );
  }

  @override
  Future<void> insertMany(List<SaleTax> taxes) {
    return _localDataSource.insertMany(
      taxes.map(SaleTaxModel.fromEntity).toList(),
    );
  }

  @override
  Future<void> replaceSaleTaxes({
    required int saleId,
    required List<SaleTax> taxes,
  }) {
    return _localDataSource.replaceSaleTaxes(
      saleId: saleId,
      taxes: taxes.map(SaleTaxModel.fromEntity).toList(),
    );
  }

  @override
  Future<int> deleteBySale(int saleId) {
    return _localDataSource.deleteBySale(saleId);
  }
}
