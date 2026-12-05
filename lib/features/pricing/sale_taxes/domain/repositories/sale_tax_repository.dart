
import '../entities/sale_tax.dart';

abstract class SaleTaxRepository {
  Future<List<SaleTax>> getBySale(int saleId);

  Stream<List<SaleTax>> watchBySale(int saleId);

  Future<List<SaleTax>> getByProduct(int productId);

  Future<SaleTax?> getById(int id);

  Future<double> getTotalTax(int saleId);

  Future<int> insert(SaleTax tax);

  Future<void> insertMany(List<SaleTax> taxes);

  Future<void> replaceSaleTaxes({
    required int saleId,
    required List<SaleTax> taxes,
  });

  Future<int> deleteBySale(int saleId);
}
