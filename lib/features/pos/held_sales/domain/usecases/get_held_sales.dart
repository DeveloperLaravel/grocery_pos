
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale.dart';
import '../repositories/pos_held_sale_repository.dart';

class GetHeldSales {
  final PosHeldSalesRepository repository;

  GetHeldSales(this.repository);

  Future<Either<Failure, List<PosHeldSale>>> run({
    int? terminalId,
    int? registerId,
    int? cashierId,
    String status = 'held',
  }) {
    return repository.getHeldSales(
      terminalId: terminalId,
      registerId: registerId,
      cashierId: cashierId,
      status: status,
    );
  }
}
