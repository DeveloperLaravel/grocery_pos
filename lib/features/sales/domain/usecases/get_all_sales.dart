
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/sale.dart';
import '../repositories/sales_repository.dart';

@lazySingleton
class GetAllSales {
  final SalesRepository _repository;

  GetAllSales(this._repository);

  Future<Either<Exception, List<Sale>>> call({
    int? limit,
    int? offset,
  }) {
    return _repository.getAllSales(
      limit: limit,
      offset: offset,
    );
  }

  Stream<List<Sale>> watch({int? limit}) {
    final stream = _repository.watchAllSales();

    if (limit == null) {
      return stream;
    }

    return stream.map(
      (sales) => sales.take(limit).toList(),
    );
  }
}
