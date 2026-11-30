import 'package:injectable/injectable.dart';

import '../../repositories/product_repository.dart';

@lazySingleton
class DeleteProductImageUseCase {
  final ProductsRepository _repository;

  DeleteProductImageUseCase(this._repository);

  Future<int> delete(int id) {
    return _repository.deleteProductImage(id);
  }
}
