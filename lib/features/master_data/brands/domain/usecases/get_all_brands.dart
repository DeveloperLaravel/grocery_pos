import 'package:injectable/injectable.dart';

import '../entities/brand.dart';
import '../repositories/brand_repository.dart';

@lazySingleton
class GetAllBrands {
  final BrandRepository repository;

  GetAllBrands(this.repository);

  Future<List<Brand>> call() {
    return repository.getAllBrands();
  }
}
