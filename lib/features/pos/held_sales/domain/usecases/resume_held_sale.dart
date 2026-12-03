
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale.dart';
import '../repositories/pos_held_sale_repository.dart';

@lazySingleton
class ResumeHeldSale {
  final PosHeldSalesRepository repository;

  ResumeHeldSale(this.repository);

  Future<Either<Failure, PosHeldSale>> run(int heldSaleId) {
    return repository.resumeHeldSale(heldSaleId);
  }
}
