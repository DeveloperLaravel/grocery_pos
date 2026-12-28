import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import 'brand_local_repository.dart';

@LazySingleton(as: BrandLocalRepository)
class BrandLocalRepositoryImpl implements BrandLocalRepository {
  final AppDatabase _database;

  const BrandLocalRepositoryImpl(this._database);

  @override
  Future<BrandDb?> getBrandById(int id) {
    return _database.brandsDao.getBrandById(id);
  }

  @override
  Future<List<BrandDb>> getAllBrands() {
    return _database.brandsDao.getAllBrands();
  }

  @override
  Stream<List<BrandDb>> watchAllBrands() {
    return _database.brandsDao.watchAllBrands();
  }

  @override
  Future<int> insertBrand(BrandsCompanion entry) {
    return _database.brandsDao.insertBrand(entry);
  }

  @override
  Future<bool> updateBrand(
    int id,
    BrandsCompanion entry,
  ) {
    return _database.brandsDao.updateBrand(id, entry);
  }

  @override
  Future<int> deleteBrand(int id) {
    return _database.brandsDao.deleteBrand(id);
  }
}
