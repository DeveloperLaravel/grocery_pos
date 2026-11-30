import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product/product_image.dart';
import '../models/product/product_image_model.dart';

class ProductImageMapper {
  const ProductImageMapper._();

  // Drift -> Model
  static ProductImageModel fromDb(ProductImageDb db) {
    return ProductImageModel(
      id: db.id,
      productId: db.productId,
      imagePath: db.imagePath,
      imageName: db.imageName,
      isPrimary: db.isPrimary,
      sortOrder: db.sortOrder,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  static ProductImage toEntity(ProductImageModel model) {
    return model;
  }

  // Entity -> Drift Companion
  static ProductImagesCompanion toCompanion(
    ProductImage entity,
  ) {
    return ProductImagesCompanion(
      productId: Value(entity.productId),
      imagePath: Value(entity.imagePath),
      imageName: Value(entity.imageName),
      isPrimary: Value(entity.isPrimary),
      sortOrder: Value(entity.sortOrder),
    );
  }
}