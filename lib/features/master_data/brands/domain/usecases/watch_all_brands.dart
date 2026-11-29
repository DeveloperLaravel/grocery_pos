import 'package:injectable/injectable.dart';

import '../entities/brand.dart';
import '../repositories/brand_repository.dart';


@lazySingleton
class WatchAllBrands {
  final BrandRepository repository;

  WatchAllBrands(this.repository);

  Stream<List<Brand>> call() {
    return repository.watchAllBrands();
  }
}