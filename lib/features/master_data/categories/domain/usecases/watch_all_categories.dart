import 'package:injectable/injectable.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class WatchAllCategories {
  final CategoryRepository _repository;

  WatchAllCategories(this._repository);

  Stream<List<Category>> call() {
    return _repository.watchAllCategories();
  }
}
