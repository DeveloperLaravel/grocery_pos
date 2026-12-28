import '../models/tax_model.dart';

abstract class TaxesLocalDataSource {
  Future<List<TaxModel>> getAllTaxes();

  Stream<List<TaxModel>> watchAllTaxes();

  Future<List<TaxModel>> getActiveTaxes();

  Stream<List<TaxModel>> watchActiveTaxes();

  Future<TaxModel?> getTaxById(int id);

  Future<TaxModel?> getTaxByCode(String code);

  Future<TaxModel?> getDefaultTax();

  Future<List<TaxModel>> searchTaxes(String query);

  Future<int> createTax(TaxModel model);

  Future<bool> updateTax(int id, TaxModel model);

  Future<bool> setTaxActive(int id, bool active);

  Future<int> deleteTax(int id);
}
