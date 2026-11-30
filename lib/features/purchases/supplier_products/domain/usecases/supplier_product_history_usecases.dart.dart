
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/supplier_products_repository.dart';

@lazySingleton
class SupplierProductHistoryUseCases {
  final SupplierProductsRepository _repository;

  SupplierProductHistoryUseCases(this._repository);

  Future<Either<Exception, int>> updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  }) {
    return _repository.updatePurchaseHistory(
      id: id,
      price: price,
      purchasedAt: purchasedAt,
    );
  }
}
