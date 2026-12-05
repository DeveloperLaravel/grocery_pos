
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';

@lazySingleton
class GetSaleTaxes {
  final SaleTaxRepository _repository;

  GetSaleTaxes(this._repository);

  TaskEither<String, List<SaleTax>> call(int saleId) {
    return TaskEither.tryCatch(
      () => _repository.getBySale(saleId),
      (error, _) => error.toString(),
    );
  }
}
