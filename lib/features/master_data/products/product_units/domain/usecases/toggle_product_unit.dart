import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_unit_repository.dart';

@lazySingleton
class ToggleProductUnit {
  final ProductUnitRepository _repository;

  ToggleProductUnit(this._repository);

  TaskEither<Exception, bool> call({
    required int id,
    required bool isActive,
  }) {
    return TaskEither.tryCatch(
      () => _repository.toggleProductUnit(
        id: id,
        isActive: isActive,
      ),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}
