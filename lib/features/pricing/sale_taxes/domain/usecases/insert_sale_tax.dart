
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';

@lazySingleton
class InsertSaleTax {
  final SaleTaxRepository _repository;

  InsertSaleTax(this._repository);

  TaskEither<String, int> call(SaleTax tax) {
    return TaskEither.tryCatch(
      () => _repository.insert(tax),
      (error, _) => error.toString(),
    );
  }
}
