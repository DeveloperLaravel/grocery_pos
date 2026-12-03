
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';


@lazySingleton
class SetPrimaryProductImage {
  final ProductImageRepository repository;

  SetPrimaryProductImage(this.repository);

  Future<Either<String, Unit>> call({
    required int productId,
    required int imageId,
  }) async {
    try {
      if (productId <= 0 || imageId <= 0) {
        return left('بيانات المنتج أو الصورة غير صالحة');
      }

      await repository.setPrimaryImage(
        productId: productId,
        imageId: imageId,
      );

      return right(unit);
    } catch (e) {
      return left('فشل تعيين الصورة الرئيسية: $e');
    }
  }
}
