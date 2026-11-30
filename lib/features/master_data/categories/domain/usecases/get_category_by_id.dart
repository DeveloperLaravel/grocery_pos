import 'package:injectable/injectable.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class GetCategoryById {
  final CategoryRepository _repository;

  GetCategoryById(this._repository);

  Future<Category?> call(int id) {
    if (id <= 0) {
      throw ArgumentError('رقم التصنيف غير صحيح');
    }

    return _repository.getCategoryById(id);
  }
}
