import 'package:injectable/injectable.dart';

import '../../domain/entities/brand.dart';
import '../../domain/repositories/brand_repository.dart';

import '../datasources/brand_local_repository.dart';
import '../mappers/brand_mapper.dart';

@LazySingleton(as: BrandRepository)
class BrandRepositoryImpl implements BrandRepository {
  final BrandLocalRepository _localRepository;

  BrandRepositoryImpl(this._localRepository);

  @override
  Future<Brand?> getBrandById(int id) async {
    final result = await _localRepository.getBrandById(id);

    if (result == null) return null;

    return BrandMapper.fromDb(result);
  }

  @override
  Future<List<Brand>> getAllBrands() async {
    final result = await _localRepository.getAllBrands();

    return BrandMapper.fromDbList(result);
  }

  @override
  Stream<List<Brand>> watchAllBrands() {
    return _localRepository.watchAllBrands().map(
          (brands) => BrandMapper.fromDbList(brands),
        );
  }

  @override
  Future<int> insertBrand(Brand brand) {
    final companion = BrandMapper.toInsertCompanion(brand);

    return _localRepository.insertBrand(companion);
  }

  @override
  Future<bool> updateBrand(Brand brand) {
    final companion = BrandMapper.toUpdateCompanion(brand);

    return _localRepository.updateBrand(
      brand.id,
      companion,
    );
  }

  @override
  Future<bool> deleteBrand(int id) async {
    final deletedRows = await _localRepository.deleteBrand(id);

    return deletedRows > 0;
  }
}
