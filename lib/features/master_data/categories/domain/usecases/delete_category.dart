import 'package:injectable/injectable.dart';

import '../repositories/category_repository.dart';

@lazySingleton
class DeleteCategory {
  final CategoryRepository _repository;

  DeleteCategory(this._repository);

  Future<bool> call(int id) async {
    if (id <= 0) {
      throw ArgumentError('رقم التصنيف غير صحيح');
    }

    final category = await _repository.getCategoryById(id);

    if (category == null) {
      throw StateError('التصنيف غير موجود');
    }

    final children = await _repository.getChildCategories(id);

    if (children.isNotEmpty) {
      throw StateError(
        'لا يمكن حذف التصنيف لأنه يحتوي على تصنيفات فرعية',
      );
    }

    return _repository.deleteCategory(id);
  }
}
