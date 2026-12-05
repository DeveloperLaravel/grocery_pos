
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';


@lazySingleton
class InsertManySaleTaxes {
  final SaleTaxRepository _repository;

  InsertManySaleTaxes(this._repository);

  TaskEither<String, Unit> call(List<SaleTax> taxes) {
    return TaskEither.tryCatch(
      () async {
        await _repository.insertMany(taxes);
        return unit;
      },
      (error, _) => error.toString(),
    );
  }
}
