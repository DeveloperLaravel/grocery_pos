import 'package:injectable/injectable.dart';

import '../entities/brand.dart';
import '../repositories/brand_repository.dart';

@lazySingleton
class UpdateBrand {
  final BrandRepository repository;

  UpdateBrand(this.repository);

  Future<bool> call(Brand brand) {
    return repository.updateBrand(brand);
  }
}
