
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale_details.dart';
import '../repositories/pos_held_sale_repository.dart';

@lazySingleton
class CreateHeldSale {
  final PosHeldSalesRepository repository;

  CreateHeldSale(this.repository);

  Future<Either<Failure, int>> run({
    required PosHeldSaleDetails details,
  }) {
    return repository.createHeldSale(details: details);
  }
}
