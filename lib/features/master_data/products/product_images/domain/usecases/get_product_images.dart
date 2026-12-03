
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';
import '../entities/product_image.dart';


@lazySingleton
class GetProductImages {
  final ProductImageRepository repository;

  GetProductImages(this.repository);

  Future<Either<String, List<ProductImage>>> call(
    int productId,
  ) async {
    try {
      if (productId <= 0) {
        return left('رقم المنتج غير صالح');
      }

      final images = await repository.getProductImages(productId);
      return right(images);
    } catch (e) {
      return left('فشل تحميل صور المنتج: $e');
    }
  }
}
