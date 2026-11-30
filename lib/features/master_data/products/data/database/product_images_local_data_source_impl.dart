import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/master_data/products/product_images_dao.dart';

import '../../../../../core/database/app_database.dart';
import 'product_images_local_data_source.dart';

@LazySingleton(as: ProductImagesLocalDataSource)
class ProductImagesLocalDataSourceImpl
    implements ProductImagesLocalDataSource {
  final ProductImagesDao _dao;

  ProductImagesLocalDataSourceImpl(this._dao);

  @override
  Future<List<ProductImageDb>> getProductImages(int productId) {
    return _dao.getProductImages(productId);
  }

  @override
  Stream<List<ProductImageDb>> watchProductImages(int productId) {
    return _dao.watchProductImages(productId);
  }

  @override
  Future<int> insertProductImage(ProductImagesCompanion entry) {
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