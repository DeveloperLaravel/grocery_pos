
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_unit_repository.dart';

@lazySingleton
class DeleteProductUnit {
  final ProductUnitRepository _repository;

  DeleteProductUnit(this._repository);

  TaskEither<Exception, bool> call(int id) {
    return TaskEither.tryCatch(
      () => _repository.deleteProductUnit(id),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}