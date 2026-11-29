
import 'package:drift/drift.dart';


import '../../../../../../core/database/app_database.dart';
import '../../domain/entities/product_image.dart';
import '../models/product_image_model.dart';

class ProductImageMapper {
  const ProductImageMapper._();

  // Database -> Model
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

  // Entity -> Model
  static ProductImageModel fromEntity(ProductImage image) {
    return ProductImageModel(
      id: image.id,
      productId: image.productId,
      imagePath: image.imagePath,
      imageName: image.imageName,
      isPrimary: image.isPrimary,
      sortOrder: image.sortOrder,
      createdAt: image.createdAt,
      updatedAt: image.updatedAt,
    );
  }

  // Database List -> Model List
  static List<ProductImageModel> fromDbList(
    List<ProductImageDb> list,
  ) {
    return list.map(fromDb).toList();
  }

  // Entity List -> Model List
  static List<ProductImageModel> fromEntityList(
    List<ProductImage> list,
  ) {
    return list.map(fromEntity).toList();
  }

  // Entity -> Insert Companion
  static ProductImagesCompanion toInsertCompanion(
    ProductImage image,
  ) {
    return ProductImagesCompanion.insert(
      productId: image.productId,
      imagePath: image.imagePath,
      imageName: Value(image.imageName),
      isPrimary: Value(image.isPrimary),
      sortOrder: Value(image.sortOrder),
      createdAt: Value(image.createdAt),
      updatedAt: Value(image.updatedAt),
    );
  }

  // Entity -> Update Companion
  static ProductImagesCompanion toUpdateCompanion(
    ProductImage image,
  ) {
    return ProductImagesCompanion(
      productId: Value(image.productId),
      imagePath: Value(image.imagePath),
      imageName: Value(image.imageName),
      isPrimary: Value(image.isPrimary),
      sortOrder: Value(image.sortOrder),
      updatedAt: Value(DateTime.now()),
    );
  }
  
}
