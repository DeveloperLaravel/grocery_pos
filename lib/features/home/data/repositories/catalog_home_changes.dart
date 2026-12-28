import 'package:injectable/injectable.dart';
import 'package:grocery_pos/features/master_data/products/data/repositories/catalog_repository.dart';

import '../../domain/repositories/home_changes.dart';

@LazySingleton(as: HomeChanges)
class CatalogHomeChanges implements HomeChanges {
  final CatalogRepository catalog;
  CatalogHomeChanges(this.catalog);

  @override
  Stream<void> watch() => catalog.dashboardChanges();
}
