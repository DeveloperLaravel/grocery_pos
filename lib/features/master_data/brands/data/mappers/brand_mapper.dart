
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/brand.dart';
import '../models/brand_model.dart';

class BrandMapper {
  const BrandMapper._();

  // Database -> Model
  static BrandModel fromDb(BrandDb db) {
    return BrandModel(
      id: db.id,
      name: db.name,
      description: db.description,
      imagePath: db.imagePath,
      isActive: db.isActive,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  static Brand toEntity(BrandModel model) {
    return model;
  }

  // Entity -> Model
  static BrandModel fromEntity(Brand brand) {
    return BrandModel(
      id: brand.id,
      name: brand.name,
      description: brand.description,
      imagePath: brand.imagePath,
      isActive: brand.isActive,
      createdAt: brand.createdAt,
      updatedAt: brand.updatedAt,
    );
  }

  // Database List -> Model List
  static List<BrandModel> fromDbList(List<BrandDb> list) {
    return list.map(fromDb).toList();
  }

  // Entity List -> Model List
  static List<BrandModel> fromEntityList(List<Brand> list) {
    return list.map(fromEntity).toList();
  }

  // Entity -> Insert Companion
  static BrandsCompanion toInsertCompanion(Brand brand) {
    return BrandsCompanion.insert(
      name: brand.name,
      description: Value(brand.description),
      imagePath: Value(brand.imagePath),
      isActive: Value(brand.isActive),
      createdAt: Value(brand.createdAt),
      updatedAt: Value(brand.updatedAt),
    );
  }

  // Entity -> Update Companion
  static BrandsCompanion toUpdateCompanion(Brand brand) {
    return BrandsCompanion(
      name: Value(brand.name),
      description: Value(brand.description),
      imagePath: Value(brand.imagePath),
      isActive: Value(brand.isActive),
      updatedAt: Value(DateTime.now()),
    );
  }
}
