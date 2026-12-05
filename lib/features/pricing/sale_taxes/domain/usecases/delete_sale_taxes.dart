
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/sale_tax_repository.dart';

@lazySingleton
class DeleteSaleTaxes {
  final SaleTaxRepository _repository;

  DeleteSaleTaxes(this._repository);

  TaskEither<String, int> call(int saleId) {
    return TaskEither.tryCatch(
      () => _repository.deleteBySale(saleId),
      (error, _) => error.toString(),
    );
  }
}
