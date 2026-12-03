
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';
import '../entities/product_image.dart';


@lazySingleton
class InsertProductImage {
  final ProductImageRepository repository;

  InsertProductImage(this.repository);

  Future<Either<String, int>> call(ProductImage image) async {
    try {
      if (image.productId <= 0) {
        return left('رقم المنتج غير صالح');
      }

      if (image.imagePath.trim().isEmpty) {
        return left('مسار الصورة مطلوب');
      }

      final id = await repository.insertProductImage(image);

      return right(id);
    } catch (e) {
      return left('فشل إضافة صورة المنتج: $e');
    }
  }
}
