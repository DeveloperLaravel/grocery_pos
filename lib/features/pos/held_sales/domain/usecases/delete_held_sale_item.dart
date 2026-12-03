
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../repositories/pos_held_sale_repository.dart';


@lazySingleton
class DeleteHeldSaleItem {
  final PosHeldSalesRepository repository;

  DeleteHeldSaleItem(this.repository);

  Future<Either<Failure, int>> run(int itemId) {
    return repository.deleteItem(itemId);
  }
}
