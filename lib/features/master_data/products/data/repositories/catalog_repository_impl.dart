import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import 'package:injectable/injectable.dart';
import '../datasources/catalog_source.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/repositories/catalog_repository.dart';

@LazySingleton(as: CatalogRepository)
class CatalogRepositoryImpl implements CatalogRepository {
  @override
  Future<int> convert(Repack request) => source.convert(request);

  final CatalogSource source;
  const CatalogRepositoryImpl(this.source);

  @override
  Stream<void> dashboardChanges() => source.dashboardChanges();
  @override
  Stream<CatalogIndex> watch() => source.watch();
  @override
  Future<ProductOptions> options(int? id) => source.options(id);
  @override
  Future<int> save(Future<int> Function() persist, CatalogChanges changes) =>
      source.save(persist, changes);
  @override
  Future<String> storePhoto(String path) => source.storePhoto(path);
  @override
  Future<void> applyEdits(List<CatalogEdit> edits) => source.applyEdits(edits);
}
