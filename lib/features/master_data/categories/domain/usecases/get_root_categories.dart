import 'package:injectable/injectable.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class GetRootCategories {
  final CategoryRepository _repository;

  GetRootCategories(this._repository);

  Future<List<Category>> call() {
    return _repository.getRootCategories();
  }
}
