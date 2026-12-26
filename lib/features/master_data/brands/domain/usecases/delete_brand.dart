import 'package:injectable/injectable.dart';

import '../repositories/brand_repository.dart';

@lazySingleton
class DeleteBrand {
  final BrandRepository repository;

  DeleteBrand(this.repository);

  Future<bool> call(int id) {
    return repository.deleteBrand(id);
  }
}
