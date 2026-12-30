import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import 'package:grocery_pos/core/services/product_media.dart';
import 'package:injectable/injectable.dart';
import 'catalog_dao.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';

@lazySingleton
class CatalogSource {
  Future<int> convert(Repack request) => dao.convert(request);

  final CatalogDao dao;
  const CatalogSource(this.dao);

  Stream<void> dashboardChanges() => dao.dashboardChanges();
  Stream<CatalogIndex> watch() => dao.watch();
  Future<ProductOptions> options(int? id) => dao.options(id);
  Future<int> save(Future<int> Function() persist, CatalogChanges changes) =>
      dao.save(persist, changes);
  Future<String> storePhoto(String path) => ProductMedia.store(path);

  Future<void> applyEdits(List<CatalogEdit> edits) => dao.applyEdits(edits);
}
