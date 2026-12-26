import 'package:grocery_pos/core/utils/sale_posting.dart';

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
    int? shiftId,
    List<PostingLine> journal = const [],
  }) {
    return _repository.createSale(
      sale: sale,
      items: items,
      shiftId: shiftId,
      journal: List.unmodifiable(journal),
    );
  }
}
