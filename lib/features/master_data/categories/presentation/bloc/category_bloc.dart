import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/category.dart';
import '../../domain/usecases/create_category.dart';
import '../../domain/usecases/delete_category.dart';
import '../../domain/usecases/get_all_categories.dart';
import '../../domain/usecases/get_category_by_id.dart';
import '../../domain/usecases/get_child_categories.dart';
import '../../domain/usecases/get_root_categories.dart';
import '../../domain/usecases/update_category.dart';
import '../../domain/usecases/watch_all_categories.dart';

import 'category_event.dart';
import 'category_state.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategoryById _getCategoryById;
  final GetAllCategories _getAllCategories;
  final WatchAllCategories _watchAllCategories;
  final GetRootCategories _getRootCategories;
  final GetChildCategories _getChildCategories;
  final CreateCategory _createCategory;
  final UpdateCategory _updateCategory;
  final DeleteCategory _deleteCategory;

  StreamSubscription<List<Category>>? _categoriesSubscription;

  CategoryBloc({
    required GetCategoryById getCategoryById,
    required GetAllCategories getAllCategories,
    required WatchAllCategories watchAllCategories,
    required GetRootCategories getRootCategories,
    required GetChildCategories getChildCategories,
    required CreateCategory createCategory,
    required UpdateCategory updateCategory,
    required DeleteCategory deleteCategory,
  })  : _getCategoryById = getCategoryById,
        _getAllCategories = getAllCategories,
        _watchAllCategories = watchAllCategories,
        _getRootCategories = getRootCategories,
        _getChildCategories = getChildCategories,
        _createCategory = createCategory,
        _updateCategory = updateCategory,
        _deleteCategory = deleteCategory,
        super(const CategoryState()) {
    on<LoadRequested>(_onLoadRequested);
    on<WatchRequested>(_onWatchRequested);
    on<GetByIdRequested>(_onGetByIdRequested);
    on<GetRootRequested>(_onGetRootRequested);
    on<GetChildrenRequested>(_onGetChildrenRequested);
    on<CreateRequested>(_onCreateRequested);
    on<UpdateRequested>(_onUpdateRequested);
    on<DeleteRequested>(_onDeleteRequested);
    on<SearchChanged>(_onSearchChanged);
    on<ClearMessages>(_onClearMessages);
    on<CategoriesUpdated>(_onCategoriesUpdated);
    on<WatchFailed>(_onWatchFailed);
  }

  // تحميل جميع التصنيفات
  Future<void> _onLoadRequested(
    LoadRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final categories = await _getAllCategories();
      final roots = await _getRootCategories();

      emit(state.copyWith(
        categories: categories,
        filteredCategories: _filterCategories(
          categories,
          state.searchQuery,
        ),
        rootCategories: roots,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // الاستماع المباشر لتغييرات قاعدة البيانات
  Future<void> _onWatchRequested(
    WatchRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _categoriesSubscription?.cancel();

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    _categoriesSubscription = _watchAllCategories().listen(
      (categories) {
        add(CategoryEvent.categoriesUpdated(categories));
      },
      onError: (Object error) {
        add(CategoryEvent.watchFailed(_errorText(error)));
      },
    );
  }

  // استقبال التصنيفات المحدثة من Stream
  void _onCategoriesUpdated(
    CategoriesUpdated event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(
      categories: event.categories,
      filteredCategories: _filterCategories(
        event.categories,
        state.searchQuery,
      ),
      rootCategories: event.categories
          .where((category) => category.parentId == null)
          .toList(),
      isWatching: true,
    ));
  }

  // جلب تصنيف بواسطة ID
  Future<void> _onGetByIdRequested(
    GetByIdRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final category = await _getCategoryById(event.id);

      emit(state.copyWith(
        selectedCategory: category,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // جلب التصنيفات الرئيسية
  Future<void> _onGetRootRequested(
    GetRootRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final categories = await _getRootCategories();

      emit(state.copyWith(
        rootCategories: categories,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // جلب التصنيفات الفرعية
  Future<void> _onGetChildrenRequested(
    GetChildrenRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final categories = await _getChildCategories(event.parentId);

      emit(state.copyWith(
        childCategories: categories,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // إضافة تصنيف
  Future<void> _onCreateRequested(
    CreateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      await _createCategory(event.category);

      emit(state.copyWith(
        isSaving: false,
        successMessage: 'تمت إضافة التصنيف بنجاح',
      ));

      add(const CategoryEvent.loadRequested());
    } catch (e) {
      emit(state.copyWith(
        isSaving: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // تعديل تصنيف
  Future<void> _onUpdateRequested(
    UpdateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final updated = await _updateCategory(event.category);

      if (!updated) {
        throw StateError('لم يتم تعديل التصنيف');
      }

      emit(state.copyWith(
        isSaving: false,
        successMessage: 'تم تعديل التصنيف بنجاح',
      ));

      add(const CategoryEvent.loadRequested());
    } catch (e) {
      emit(state.copyWith(
        isSaving: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // حذف تصنيف
  Future<void> _onDeleteRequested(
    DeleteRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final deleted = await _deleteCategory(event.id);

      if (!deleted) {
        throw StateError('لم يتم حذف التصنيف');
      }

      emit(state.copyWith(
        isDeleting: false,
        successMessage: 'تم حذف التصنيف بنجاح',
      ));

      add(const CategoryEvent.loadRequested());
    } catch (e) {
      emit(state.copyWith(
        isDeleting: false,
        errorMessage: _errorText(e),
      ));
    }
  }

  // البحث
  void _onSearchChanged(
    SearchChanged event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(
      searchQuery: event.query,
      filteredCategories: _filterCategories(
        state.categories,
        event.query,
      ),
    ));
  }

  // مسح رسائل النجاح والخطأ
  void _onClearMessages(
    ClearMessages event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // فشل مراقبة قاعدة البيانات
  void _onWatchFailed(
    WatchFailed event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(
      isWatching: false,
      errorMessage: event.message,
    ));
  }

  // تصفية التصنيفات حسب الاسم
  List<Category> _filterCategories(
    List<Category> categories,
    String query,
  ) {
    final value = query.trim().toLowerCase();

    if (value.isEmpty) return categories;

    return categories.where((category) {
      return category.name.toLowerCase().contains(value) ||
          (category.description?.toLowerCase().contains(value) ?? false);
    }).toList();
  }

  String _errorText(Object error) {
    return error.toString().replaceFirst('Bad state: ', '');
  }

  @override
  Future<void> close() async {
    await _categoriesSubscription?.cancel();
    return super.close();
  }
}