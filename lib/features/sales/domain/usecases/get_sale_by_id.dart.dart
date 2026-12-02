
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale.dart';
import '../repositories/sales_repository.dart';

@lazySingleton
class GetSaleById {
  final SalesRepository _repository;

  GetSaleById(this._repository);

  Future<Either<Exception, Sale?>> call(int saleId) {
    return _repository.getSaleById(saleId);
  }
}
