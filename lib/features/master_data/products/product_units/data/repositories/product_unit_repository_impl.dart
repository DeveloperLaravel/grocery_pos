import 'package:injectable/injectable.dart';

import '../../domain/entities/product_unit.dart';
import '../../domain/repositories/product_unit_repository.dart';
import '../datasources/product_unit_local_repository.dart';
import '../mappers/product_unit_mapper.dart';

@LazySingleton(as: ProductUnitRepository)
class ProductUnitRepositoryImpl implements ProductUnitRepository {
  final ProductUnitLocalRepository _localRepository;

  ProductUnitRepositoryImpl(this._localRepository);

  @override
  Future<List<ProductUnit>> getProductUnits(int productId) async {
    final rows = await _localRepository.getProductUnits(productId);
    return rows
        .map(ProductUnitMapper.fromDb)
        .map(ProductUnitMapper.toEntity)
        .toList();
  }

  @override
  Stream<List<ProductUnit>> watchProductUnits(int productId) {
    return _localRepository.watchProductUnits(productId).map(
          (rows) => rows
              .map(ProductUnitMapper.fromDb)
              .map(ProductUnitMapper.toEntity)
              .toList(),
        );
  }

  @override
  Future<ProductUnit?> getUnitById(int id) async {
    final row = await _localRepository.getUnitById(id);
    if (row == null) return null;

    return ProductUnitMapper.toEntity(ProductUnitMapper.fromDb(row));
  }

  @override
  Future<int> insertProductUnit(ProductUnit unit) {
    return _localRepository.insertProductUnit(
      ProductUnitMapper.toInsertCompanion(unit),
    );
  }

  @override
  Future<bool> updateProductUnit(ProductUnit unit) {
    return _localRepository.updateProductUnit(
      unit.id,
      ProductUnitMapper.toUpdateCompanion(unit),
    );
  }

  @override
  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  }) {
    return _localRepository.setBaseUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  }) {
    return _localRepository.setDefaultUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<bool> deleteProductUnit(int id) async {
    return await _localRepository.deleteProductUnit(id) > 0;
  }

  @override
  Future<bool> toggleProductUnit({
    required int id,
    required bool isActive,
  }) {
    return _localRepository.toggleProductUnit(
      id: id,
      isActive: isActive,
    );
  }
}
