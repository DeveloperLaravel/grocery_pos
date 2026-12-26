import 'package:injectable/injectable.dart';

import '../entities/brand.dart';
import '../repositories/brand_repository.dart';

@lazySingleton
class GetBrandById {
  final BrandRepository repository;

  GetBrandById(this.repository);

  Future<Brand?> call(int id) {
    return repository.getBrandById(id);
  }
}
