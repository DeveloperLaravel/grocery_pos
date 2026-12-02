
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../repositories/pos_held_sale_repository.dart';


class DeleteHeldSale {
  final PosHeldSalesRepository repository;

  DeleteHeldSale(this.repository);

  Future<Either<Failure, int>> run(int heldSaleId) {
    return repository.deleteHeldSalePermanently(heldSaleId);
  }
}
