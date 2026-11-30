import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository_impl.dart';
import 'package:injectable/injectable.dart';


@lazySingleton
class GetLowStockProductsUseCase {
  final InventoryRepository repository;

  const GetLowStockProductsUseCase(this.repository);

  TaskEither<Failure, List<InventoryItem>> call() {
    return repository.getLowStockProducts();
  }
}