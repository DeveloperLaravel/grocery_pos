import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import '../entities/catalog.dart';

abstract interface class CatalogRepository {
  Future<int> convert(Repack request);

  Stream<void> dashboardChanges();
  Stream<CatalogIndex> watch();
  Future<ProductOptions> options(int? id);
  Future<int> save(Future<int> Function() persist, CatalogChanges changes);
  Future<String> storePhoto(String path);

  Future<void> applyEdits(List<CatalogEdit> edits);
}
