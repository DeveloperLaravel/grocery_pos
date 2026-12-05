
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';

@lazySingleton
class GetSaleTaxesByProduct {
  final SaleTaxRepository _repository;

  GetSaleTaxesByProduct(this._repository);

  TaskEither<String, List<SaleTax>> call(int productId) {
    return TaskEither.tryCatch(
      () => _repository.getByProduct(productId),
      (error, _) => error.toString(),
    );
  }
}
