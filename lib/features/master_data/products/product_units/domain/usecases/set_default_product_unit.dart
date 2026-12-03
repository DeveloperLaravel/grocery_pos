
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_unit_repository.dart';

@lazySingleton
class SetDefaultProductUnit {
  final ProductUnitRepository _repository;

  SetDefaultProductUnit(this._repository);

  TaskEither<Exception, Unit> call({
    required int productId,
    required int unitId,
  }) {
    return TaskEither.tryCatch(
      () async {
        await _repository.setDefaultUnit(
          productId: productId,
          unitId: unitId,
        );
        return unit;
      },
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}