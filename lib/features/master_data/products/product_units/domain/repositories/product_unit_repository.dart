
import '../entities/product_unit.dart';

abstract class ProductUnitRepository {
  Future<List<ProductUnit>> getProductUnits(int productId);

  Stream<List<ProductUnit>> watchProductUnits(int productId);

  Future<ProductUnit?> getUnitById(int id);

  Future<int> insertProductUnit(ProductUnit unit);

  Future<bool> updateProductUnit(ProductUnit unit);

  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  });

  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  });

  Future<bool> deleteProductUnit(int id);

  Future<bool> toggleProductUnit({
    required int id,
    required bool isActive,
  });
}
