
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';


@lazySingleton
class ReplaceSaleTaxes {
  final SaleTaxRepository _repository;

  ReplaceSaleTaxes(this._repository);

  TaskEither<String, Unit> call({
    required int saleId,
    required List<SaleTax> taxes,
  }) {
    return TaskEither.tryCatch(
      () async {
        await _repository.replaceSaleTaxes(
          saleId: saleId,
          taxes: taxes,
        );
        return unit;
      },
      (error, _) => error.toString(),
    );
  }
}
