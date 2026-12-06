import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';

import '../entities/sync_queue.dart';
import '../entities/sync_log.dart';
import '../repositories/system_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CreateSaleUseCase {
  final SalesRepository repository;

  const CreateSaleUseCase(this.repository);

  TaskEither<Failure, Sale> call({
    required List<CartItem> items,
    required double discount,
    required double paidAmount,
    required String paymentMethod,
  }) {
    return repository.createSale(
      items: items,
      discount: discount,
      paidAmount: paidAmount,
      paymentMethod: paymentMethod,
    );
  }
}