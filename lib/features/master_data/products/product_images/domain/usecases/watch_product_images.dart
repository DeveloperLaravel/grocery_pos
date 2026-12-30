import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';
import '../entities/product_image.dart';

@lazySingleton
class WatchProductImages {
  final ProductImageRepository repository;

  WatchProductImages(this.repository);

  Either<String, Stream<List<ProductImage>>> call(int productId) {
    if (productId <= 0) {
      return left('رقم المنتج غير صالح');
    }

    try {
      return right(repository.watchProductImages(productId));
    } catch (e) {
      return left('فشل مراقبة صور المنتج: $e');
    }
  }

  Stream<String?> primaryPath(int productId) => call(productId).fold(
    (_) => Stream<String?>.value(null),
    (images) => images.map(selectPath).distinct(),
  );
  static String? selectPath(List<ProductImage> images) {
    ProductImage? best;
    for (final image in images) {
      if (best == null ||
          (image.isPrimary && !best.isPrimary) ||
          (image.isPrimary == best.isPrimary &&
              image.sortOrder < best.sortOrder)) {
        best = image;
      }
    }
    return best?.imagePath;
  }
}
