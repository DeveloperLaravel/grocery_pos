import 'package:injectable/injectable.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class GetChildCategories {
  final CategoryRepository _repository;

  GetChildCategories(this._repository);

  Future<List<Category>> call(int parentId) {
    if (parentId <= 0) {
      throw ArgumentError('رقم التصنيف الرئيسي غير صحيح');
    }

    return _repository.getChildCategories(parentId);
  }
}
