import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import 'package:injectable/injectable.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/repositories/catalog_repository.dart';

@lazySingleton
class ManageCatalog {
  Future<int> convert(Repack request) => repository.convert(request);

  final CatalogRepository repository;
  const ManageCatalog(this.repository);

  Stream<void> dashboardChanges() => repository.dashboardChanges();
  Stream<CatalogIndex> watch() => repository.watch();
  Future<ProductOptions> options(int? id) => repository.options(id);
  Future<int> save(Future<int> Function() persist, CatalogChanges changes) =>
      repository.save(persist, changes);
  Future<String> storePhoto(String path) => repository.storePhoto(path);

  Future<void> applyEdits(List<CatalogEdit> edits) =>
      repository.applyEdits(edits);
}
