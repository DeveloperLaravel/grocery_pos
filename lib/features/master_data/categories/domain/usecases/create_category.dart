import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class CreateCategory {
  final CategoryRepository _repository;

  CreateCategory(this._repository);

  Future<int> call(Category category) async {
    final name = category.name.trim();

    if (name.isEmpty) {
      throw ArgumentError('اسم التصنيف مطلوب');
    }

    if (name.length > 100) {
      throw ArgumentError('اسم التصنيف يجب ألا يتجاوز 100 حرف');
    }

    final categories = await _repository.getAllCategories();

    final duplicate = categories.any(
      (item) => item.name.trim().toLowerCase() == name.toLowerCase(),
    );

    if (duplicate) {
      throw StateError('يوجد تصنيف بهذا الاسم بالفعل');
    }

    if (category.parentId != null) {
      final parent = await _repository.getCategoryById(
        category.parentId!,
      );

      if (parent == null) {
        throw StateError('التصنيف الرئيسي غير موجود');
      }
    }

    return _repository.insertCategory(category);
  }
}
