
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository_impl.dart';

// =============================================
// Get Inventory
// =============================================
@lazySingleton
class GetInventoryUseCase {
  final InventoryRepository repository;

  const GetInventoryUseCase(this.repository);

  TaskEither<Failure, List<InventoryItem>> call() {
    return repository.getInventory();
  }
}





