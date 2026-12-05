
import '../models/sale_tax_model.dart';

abstract class SaleTaxLocalDataSource {
  Future<List<SaleTaxModel>> getBySale(int saleId);

  Stream<List<SaleTaxModel>> watchBySale(int saleId);

  Future<List<SaleTaxModel>> getByProduct(int productId);

  Future<SaleTaxModel?> getById(int id);

  Future<double> getTotalTax(int saleId);

  Future<int> insert(SaleTaxModel tax);

  Future<void> insertMany(List<SaleTaxModel> taxes);

  Future<void> replaceSaleTaxes({
    required int saleId,
    required List<SaleTaxModel> taxes,
  });

  Future<int> deleteBySale(int saleId);
}
