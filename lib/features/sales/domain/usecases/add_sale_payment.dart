
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_payment.dart';
import '../repositories/sales_repository.dart';

@lazySingleton
class AddSalePayment {
  final SalesRepository _repository;

  AddSalePayment(this._repository);

  Future<Either<Exception, int>> call(
    SalePayment payment,
  ) {
    return _repository.addPayment(payment);
  }
}
