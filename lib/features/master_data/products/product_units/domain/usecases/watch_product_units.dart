
import 'package:injectable/injectable.dart';

import '../entities/product_unit.dart';
import '../repositories/product_unit_repository.dart';

@lazySingleton
class WatchProductUnits {
  final ProductUnitRepository _repository;

  WatchProductUnits(this._repository);

  Stream<List<ProductUnit>> call(int productId) {
    return _repository.watchProductUnits(productId);
  }
}
