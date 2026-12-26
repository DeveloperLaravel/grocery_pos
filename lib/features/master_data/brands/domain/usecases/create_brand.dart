import 'package:injectable/injectable.dart';

import '../entities/brand.dart';
import '../repositories/brand_repository.dart';

@lazySingleton
class CreateBrand {
  final BrandRepository repository;

  CreateBrand(this.repository);

  Future<int> call(Brand brand) {
    return repository.insertBrand(brand);
  }
}
