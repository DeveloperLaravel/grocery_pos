import '../entities/product_stock.dart';
import '../repositories/product_stocks_repository_impl.dart';
import 'package:injectable/injectable.dart';


@lazySingleton
class WatchLowStockProductsUseCase {
  final InventoryRepository repository;

  const WatchLowStockProductsUseCase(this.repository);

  Stream<List<InventoryItem>> call() {
    return repository.watchLowStockProducts();
  }
}