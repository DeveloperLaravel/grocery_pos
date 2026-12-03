
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_unit.dart';
import '../repositories/product_unit_repository.dart';

@lazySingleton
class GetProductUnitById {
  final ProductUnitRepository _repository;

  GetProductUnitById(this._repository);

  TaskEither<Exception, ProductUnit?> call(int id) {
    return TaskEither.tryCatch(
      () => _repository.getUnitById(id),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}
