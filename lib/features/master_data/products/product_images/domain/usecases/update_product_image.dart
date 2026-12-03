
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';
import '../entities/product_image.dart';

@lazySingleton
class UpdateProductImage {
  final ProductImageRepository repository;

  UpdateProductImage(this.repository);

  Future<Either<String, bool>> call(ProductImage image) async {
    try {
      if (image.id <= 0) {
        return left('رقم الصورة غير صالح');
      }

      if (image.imagePath.trim().isEmpty) {
        return left('مسار الصورة مطلوب');
      }

      final result = await repository.updateProductImage(image);

      return right(result);
    } catch (e) {
      return left('فشل تحديث صورة المنتج: $e');
    }
  }
}
