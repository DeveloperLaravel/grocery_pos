import 'package:injectable/injectable.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class GetAllCategories {
  final CategoryRepository _repository;

  GetAllCategories(this._repository);

  Future<List<Category>> call() {
    return _repository.getAllCategories();
  }
}
