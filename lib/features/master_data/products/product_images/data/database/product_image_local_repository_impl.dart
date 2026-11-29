
import 'package:injectable/injectable.dart';

import '../../../../../../core/database/app_database.dart';
import '../../../../../../core/database/daos/master_data/products/product_images_dao.dart';
import '../database/product_image_local_repository.dart';


@LazySingleton(as: ProductImageLocalRepository)
class ProductImageLocalRepositoryImpl
    implements ProductImageLocalRepository {
  final ProductImagesDao _dao;

  ProductImageLocalRepositoryImpl(this._dao);

  @override
  Future<List<ProductImageDb>> getProductImages(int productId) {
    return _dao.getProductImages(productId);
  }

  @override
  Stream<List<ProductImageDb>> watchProductImages(int productId) {
    return _dao.watchProductImages(productId);
  }

  @override
  Future<int> insertProductImage(
    ProductImagesCompanion entry,
  ) {
    return _dao.insertProductImage(entry);
  }

  @override
  Future<bool> updateProductImage(
    int id,
    ProductImagesCompanion entry,
  ) {
    return _dao.updateProductImage(id, entry);
  }

  @override
  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  }) {
    return _dao.setPrimaryImage(
      productId: productId,
      imageId: imageId,
    );
  }

  @override
  Future<int> deleteProductImage(int id) {
    return _dao.deleteProductImage(id);
  }
}
