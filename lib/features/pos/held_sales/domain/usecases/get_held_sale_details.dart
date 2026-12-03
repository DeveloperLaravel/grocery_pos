
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale_details.dart';
import '../repositories/pos_held_sale_repository.dart';

@lazySingleton
class GetHeldSaleDetails {
  final PosHeldSalesRepository repository;

  GetHeldSaleDetails(this.repository);

  Future<Either<Failure, PosHeldSaleDetails>> run(
    int heldSaleId,
  ) {
    return repository.getHeldSaleDetails(heldSaleId);
  }
}
