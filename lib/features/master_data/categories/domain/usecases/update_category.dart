
import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@lazySingleton
class UpdateCategory {
  final CategoryRepository _repository;

  UpdateCategory(this._repository);

  Future<bool> call(Category category) async {
    // التحقق من رقم التصنيف
    if (category.id <= 0) {
      throw ArgumentError('رقم التصنيف غير صحيح');
    }

    // التحقق من الاسم
    final name = category.name.trim();

    if (name.isEmpty) {
      throw ArgumentError('اسم التصنيف مطلوب');
    }

    if (name.length > 100) {
      throw ArgumentError('اسم التصنيف يجب ألا يتجاوز 100 حرف');
    }

    // التأكد من وجود التصنيف
    final existing = await _repository.getCategoryById(category.id);

    if (existing == null) {
      throw StateError('التصنيف غير موجود');
    }

    // التحقق من عدم تكرار الاسم
    final categories = await _repository.getAllCategories();

    final duplicate = categories.any(
      (item) =>
          item.id != category.id &&
          item.name.trim().toLowerCase() == name.toLowerCase(),
    );

    if (duplicate) {
      throw StateError('يوجد تصنيف آخر بهذا الاسم');
    }

    // التحقق من التصنيف الأب
    if (category.parentId != null) {
      if (category.parentId == category.id) {
        throw StateError('لا يمكن جعل التصنيف أباً لنفسه');
      }

      final parent = await _repository.getCategoryById(
        category.parentId!,
      );

      if (parent == null) {
        throw StateError('التصنيف الرئيسي غير موجود');
      }

      // منع وضع التصنيف داخل أحد أبنائه أو أحفاده
      final categoriesById = {
        for (final item in categories) item.id: item,
      };

      int? currentParentId = category.parentId;

      while (currentParentId != null) {
        if (currentParentId == category.id) {
          throw StateError(
            'لا يمكن وضع التصنيف داخل أحد تصنيفاته الفرعية',
          );
        }

        currentParentId = categoriesById[currentParentId]?.parentId;
      }
    }

    // تنفيذ التعديل
    return _repository.updateCategory(category);
  }
}
