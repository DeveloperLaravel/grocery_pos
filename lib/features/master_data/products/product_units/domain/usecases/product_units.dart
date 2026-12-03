
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_unit.dart';
import '../repositories/product_unit_repository.dart';


// =====================================================
// GET PRODUCT UNITS
// =====================================================

@lazySingleton
class GetProductUnits {
  final ProductUnitRepository _repository;

  GetProductUnits(this._repository);

  TaskEither<Exception, List<ProductUnit>> call(int productId) {
    return TaskEither.tryCatch(
      () => _repository.getProductUnits(productId),
      (error, stackTrace) => Exception(error.toString()),
    );
  }
}
