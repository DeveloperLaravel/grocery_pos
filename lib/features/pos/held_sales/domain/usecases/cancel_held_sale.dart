
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../repositories/pos_held_sale_repository.dart';

@lazySingleton
class CancelHeldSale {
  final PosHeldSalesRepository repository;

  CancelHeldSale(this.repository);

  Future<Either<Failure, int>> run({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  }) {
    return repository.cancelHeldSale(
      heldSaleId: heldSaleId,
      reason: reason,
      updatedBy: updatedBy,
    );
  }
}
