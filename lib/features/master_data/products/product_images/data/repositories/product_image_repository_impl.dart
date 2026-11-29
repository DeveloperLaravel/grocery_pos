
import '../../../domain/entities/product/product_image.dart';

abstract class ProductImageRepository {
  Future<List<ProductImage>> getProductImages(int productId);

  Stream<List<ProductImage>> watchProductImages(int productId);

  Future<int> insertProductImage(ProductImage image);

  Future<bool> updateProductImage(ProductImage image);

  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  });

  Future<bool> deleteProductImage(int id);
}
