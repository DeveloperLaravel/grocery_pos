
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/sale_tax_repository.dart';


@lazySingleton
class GetTotalSaleTax {
  final SaleTaxRepository _repository;

  GetTotalSaleTax(this._repository);

  TaskEither<String, double> call(int saleId) {
    return TaskEither.tryCatch(
      () => _repository.getTotalTax(saleId),
      (error, _) => error.toString(),
    );
  }
}
