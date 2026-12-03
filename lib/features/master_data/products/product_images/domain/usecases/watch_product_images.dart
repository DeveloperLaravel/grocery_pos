 
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';
import '../entities/product_image.dart';


@lazySingleton
class WatchProductImages {
  final ProductImageRepository repository;

  WatchProductImages(this.repository);

  Either<String, Stream<List<ProductImage>>> call(
    int productId,
  ) {
    if (productId <= 0) {
      return left('رقم المنتج غير صالح');
    }

    try {
      return right(repository.watchProductImages(productId));
    } catch (e) {
      return left('فشل مراقبة صور المنتج: $e');
    }
  }
}
