
import 'package:injectable/injectable.dart';

import '../../../data/database/product_images_local_data_source.dart';
import '../../domain/entities/product_image.dart';
import '../../domain/repositories/product_image_repository.dart';
import '../mapper/product_image_mapper.dart';

@LazySingleton(as: ProductImageRepository)
class ProductImageRepositoryImpl implements ProductImageRepository {
  final ProductImagesLocalDataSource _localDataSource;

  ProductImageRepositoryImpl(this._localDataSource);

  @override
  Future<List<ProductImage>> getProductImages(int productId) async {
    final rows = await _localDataSource.getProductImages(productId);
    return rows.map(ProductImageMapper.fromDb).toList();
  }

  @override
  Stream<List<ProductImage>> watchProductImages(int productId) {
    return _localDataSource
        .watchProductImages(productId)
        .map((rows) => rows.map(ProductImageMapper.fromDb).toList());
  }

  @override
  Future<int> insertProductImage(ProductImage image) {
    return _localDataSource.insertProductImage(
      ProductImageMapper.toInsertCompanion(image),
    );
  }

  @override
  Future<bool> updateProductImage(ProductImage image) {
    return _localDataSource.updateProductImage(
      image.id,
      ProductImageMapper.toUpdateCompanion(image),
    );
  }

  @override
  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  }) {
    return _localDataSource.setPrimaryImage(
      productId: productId,
      imageId: imageId,
    );
  }

  @override
  Future<bool> deleteProductImage(int id) async {
    return await _localDataSource.deleteProductImage(id) > 0;
  }
}
