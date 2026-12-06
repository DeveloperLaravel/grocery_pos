import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';

import '../entities/sync_log.dart';
import '../repositories/system_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetSaleDetailsUseCase {
  final SalesRepository repository;

  const GetSaleDetailsUseCase(this.repository);

  TaskEither<Failure, Sale> call(int saleId) {
    return repository.getSaleDetails(saleId);
  }
}