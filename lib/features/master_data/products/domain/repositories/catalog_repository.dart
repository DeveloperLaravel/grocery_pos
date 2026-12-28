import '../entities/catalog.dart';

abstract interface class CatalogRepository {
  Stream<void> dashboardChanges();
  Stream<CatalogIndex> watch();
  Future<ProductOptions> options(int? id);
  Future<int> save(Future<int> Function() persist, CatalogChanges changes);
  Future<String> storePhoto(String path);

  Future<void> applyEdits(List<CatalogEdit> edits);
}
