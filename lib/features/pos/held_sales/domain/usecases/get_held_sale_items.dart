
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale_item.dart';
import '../repositories/pos_held_sale_repository.dart';


@lazySingleton
class GetHeldSaleItems {
  final PosHeldSalesRepository repository;

  GetHeldSaleItems(this.repository);

  Future<Either<Failure, List<PosHeldSaleItem>>> run(
    int heldSaleId,
  ) {
    return repository.getHeldSaleItems(heldSaleId);
  }
}
