
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';

@lazySingleton
class GetSaleTaxById {
  final SaleTaxRepository _repository;

  GetSaleTaxById(this._repository);

  TaskEither<String, SaleTax?> call(int id) {
    return TaskEither.tryCatch(
      () => _repository.getById(id),
      (error, _) => error.toString(),
    );
  }
}
