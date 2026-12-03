
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale_item.dart';
import '../repositories/pos_held_sale_repository.dart';

@lazySingleton
class UpdateHeldSaleItem {
  final PosHeldSalesRepository repository;

  UpdateHeldSaleItem(this.repository);

  Future<Either<Failure, bool>> run(PosHeldSaleItem item) {
    return repository.updateItem(item);
  }
}
