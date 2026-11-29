

import '../../../../../../core/database/app_database.dart';


abstract class ProductUnitLocalRepository {
  Future<List<ProductUnitDb>> getProductUnits(int productId);

  Stream<List<ProductUnitDb>> watchProductUnits(int productId);

  Future<ProductUnitDb?> getUnitById(int id);

  Future<int> insertProductUnit(
    ProductUnitsCompanion entry,
  );

  Future<bool> updateProductUnit(
    int id,
    ProductUnitsCompanion entry,
  );

  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  });

  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  });

  Future<int> deleteProductUnit(int id);

  Future<bool> toggleProductUnit({
    required int id,
    required bool isActive,
  });
}
