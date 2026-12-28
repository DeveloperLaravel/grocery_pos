import 'package:grocery_pos/features/master_data/brands/domain/entities/brand.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/get_all_brands.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/watch_all_brands.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/create_brand.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/update_brand.dart';
import 'package:grocery_pos/features/master_data/categories/domain/entities/category.dart';
import 'package:grocery_pos/features/master_data/categories/domain/usecases/get_all_categories.dart';
import 'package:grocery_pos/features/master_data/categories/domain/usecases/watch_all_categories.dart';
import 'package:grocery_pos/features/master_data/categories/domain/usecases/create_category.dart';
import 'package:grocery_pos/features/master_data/categories/domain/usecases/update_category.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ManageGroups {
  final GetAllBrands brands;
  final GetAllCategories categories;
  final WatchAllBrands watchBrands;
  final WatchAllCategories watchCategories;
  final CreateBrand _createBrand;
  final UpdateBrand _updateBrand;
  final CreateCategory _createCategory;
  final UpdateCategory _updateCategory;
  const ManageGroups(this.brands, this.categories, this.watchBrands,
      this.watchCategories, this._createBrand, this._updateBrand,
      this._createCategory, this._updateCategory);

  Future<int> saveBrand(int? id, Brand value) async {
    if (id == null) return _createBrand(value);
    if (value.id != id || !await _updateBrand(value)) {
      throw StateError('تعذر تعديل الماركة');
    }
    return id;
  }

  Future<int> saveCategory(int? id, Category value) async {
    if (id == null) return _createCategory(value);
    if (value.id != id || !await _updateCategory(value)) {
      throw StateError('تعذر تعديل التصنيف');
    }
    return id;
  }
}
