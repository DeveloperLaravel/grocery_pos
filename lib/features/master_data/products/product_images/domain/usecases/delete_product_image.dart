
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/product_image_repository.dart';


@lazySingleton
class DeleteProductImage {
  final ProductImageRepository repository;

  DeleteProductImage(this.repository);

  Future<Either<String, bool>> call(int id) async {
    try {
      if (id <= 0) {
        return left('رقم الصورة غير صالح');
      }

      final result = await repository.deleteProductImage(id);

      return right(result);
    } catch (e) {
      return left('فشل حذف صورة المنتج: $e');
    }
  }
}
