
import 'package:fpdart/fpdart.dart';

import 'package:injectable/injectable.dart';

import '../entities/product_unit.dart';
import '../repositories/product_unit_repository.dart';

@lazySingleton
class InsertProductUnit {
  final ProductUnitRepository _repository;

  InsertProductUnit(this._repository);

  TaskEither<Exception, int> call(ProductUnit unit) {
    return TaskEither.tryCatch(
      () => _repository.insertProductUnit(unit),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}
