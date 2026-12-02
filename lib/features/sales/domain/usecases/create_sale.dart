
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale.dart';
import '../entities/sale_item.dart';
import '../repositories/sales_repository.dart';

@lazySingleton
class CreateSale {
  final SalesRepository _repository;

  CreateSale(this._repository);

  Future<Either<Exception, int>> call({
    required Sale sale,
    required List<SaleItem> items,
  }) {
    return _repository.createSale(
      sale: sale,
      items: items,
    );
  }
}
