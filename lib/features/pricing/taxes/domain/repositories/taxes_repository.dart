import 'package:fpdart/fpdart.dart';

import '../entities/tax.dart';

abstract class TaxesRepository {
  Future<Either<Exception, List<Tax>>> getAllTaxes();

  Stream<List<Tax>> watchAllTaxes();

  Future<Either<Exception, List<Tax>>> getActiveTaxes();

  Stream<List<Tax>> watchActiveTaxes();

  Future<Either<Exception, Tax?>> getTaxById(int id);

  Future<Either<Exception, Tax?>> getTaxByCode(String code);

  Future<Either<Exception, Tax?>> getDefaultTax();

  Future<Either<Exception, List<Tax>>> searchTaxes(
    String query,
  );

  Future<Either<Exception, int>> createTax(Tax tax);

  Future<Either<Exception, bool>> updateTax(
    int id,
    Tax tax,
  );

  Future<Either<Exception, bool>> setTaxActive(
    int id,
    bool active,
  );

  Future<Either<Exception, int>> deleteTax(int id);
}
