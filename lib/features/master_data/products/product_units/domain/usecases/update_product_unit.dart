
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_unit.dart';
import '../repositories/product_unit_repository.dart';

@lazySingleton
class UpdateProductUnit {
  final ProductUnitRepository _repository;

  UpdateProductUnit(this._repository);

  TaskEither<Exception, bool> call(ProductUnit unit) {
    return TaskEither.tryCatch(
      () => _repository.updateProductUnit(unit),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}