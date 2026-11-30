import 'package:injectable/injectable.dart';

import '../../repositories/product_repository.dart';



@lazySingleton
class SetPrimaryImageUseCase {
  final ProductsRepository _repository;

  SetPrimaryImageUseCase(this._repository);

  Future<void> setPrimary({
    required int productId,
    required int imageId,
  }) {
    return _repository.setPrimaryImage(
      productId: productId,
      imageId: imageId,
    );
  }
}