

import '../../../../../../core/database/app_database.dart';


abstract class ProductImageLocalRepository {
  Future<List<ProductImageDb>> getProductImages(int productId);

  Stream<List<ProductImageDb>> watchProductImages(int productId);

  Future<int> insertProductImage(
    ProductImagesCompanion entry,
  );

  Future<bool> updateProductImage(
    int id,
    ProductImagesCompanion entry,
  );

  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  });

  Future<int> deleteProductImage(int id);
}
