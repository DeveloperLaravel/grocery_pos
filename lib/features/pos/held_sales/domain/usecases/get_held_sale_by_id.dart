
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale.dart';
import '../repositories/pos_held_sale_repository.dart';

class GetHeldSaleById {
  final PosHeldSalesRepository repository;

  GetHeldSaleById(this.repository);

  Future<Either<Failure, PosHeldSale?>> run(int id) {
    return repository.getHeldSaleById(id);
  }
}
