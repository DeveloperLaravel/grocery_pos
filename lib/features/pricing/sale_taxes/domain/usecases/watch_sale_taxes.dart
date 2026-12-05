
import 'package:injectable/injectable.dart';

import '../entities/sale_tax.dart';
import '../repositories/sale_tax_repository.dart';


@lazySingleton
class WatchSaleTaxes {
  final SaleTaxRepository _repository;

  WatchSaleTaxes(this._repository);

  Stream<List<SaleTax>> call(int saleId) {
    return _repository.watchBySale(saleId);
  }
}
