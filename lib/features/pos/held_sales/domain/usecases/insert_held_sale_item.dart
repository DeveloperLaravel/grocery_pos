
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale_item.dart';
import '../repositories/pos_held_sale_repository.dart';

class InsertHeldSaleItem {
  final PosHeldSalesRepository repository;

  InsertHeldSaleItem(this.repository);

  Future<Either<Failure, int>> run(PosHeldSaleItem item) {
    return repository.insertItem(item);
  }
}
