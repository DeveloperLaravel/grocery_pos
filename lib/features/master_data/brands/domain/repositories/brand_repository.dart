
import '../entities/brand.dart';

abstract class BrandRepository {
  Future<Brand?> getBrandById(int id);

  Future<List<Brand>> getAllBrands();

  Stream<List<Brand>> watchAllBrands();

  Future<int> insertBrand(Brand brand);

  Future<bool> updateBrand(Brand brand);

  Future<bool> deleteBrand(int id);
}
