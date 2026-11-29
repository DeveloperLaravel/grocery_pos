

import '../../../../../core/database/app_database.dart';


abstract class BrandLocalRepository {
  Future<BrandDb?> getBrandById(int id);

  Future<List<BrandDb>> getAllBrands();

  Stream<List<BrandDb>> watchAllBrands();

  Future<int> insertBrand(BrandsCompanion entry);

  Future<bool> updateBrand(
    int id,
    BrandsCompanion entry,
  );

  Future<int> deleteBrand(int id);
}
