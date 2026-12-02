
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/sales_repository.dart';


@lazySingleton
class CancelSale {
  final SalesRepository _repository;

  CancelSale(this._repository);

  Future<Either<Exception, bool>> call({
    required int saleId,
    required String reason,
  }) {
    return _repository.cancelSale(
      saleId: saleId,
      reason: reason,
    );
  }
}
