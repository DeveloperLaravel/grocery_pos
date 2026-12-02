
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale.dart';
import '../repositories/pos_held_sale_repository.dart';

class WatchHeldSales {
  final PosHeldSalesRepository repository;

  WatchHeldSales(this.repository);

  Stream<Either<Failure, List<PosHeldSale>>> run({
    int? terminalId,
    int? registerId,
    int? cashierId,
  }) {
    return repository.watchHeldSales(
      terminalId: terminalId,
      registerId: registerId,
      cashierId: cashierId,
    );
  }
}
