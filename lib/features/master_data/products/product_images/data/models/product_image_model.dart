
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_image.dart';

part 'product_image_model.freezed.dart';

@freezed
abstract class ProductImageModel
    with _$ProductImageModel
    implements ProductImage {
  const factory ProductImageModel({
    required int id,
    required int productId,
    required String imagePath,
    String? imageName,
    @Default(false) bool isPrimary,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductImageModel;
}
