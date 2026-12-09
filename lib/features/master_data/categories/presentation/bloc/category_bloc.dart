import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'dart:developer' as developer;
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
    on<CategoryLoadRequested>(_onLoadRequested);
    on<CategoryWatchRequested>(_onWatchRequested);
    on<CategoryGetByIdRequested>(_onGetByIdRequested);
    on<CategoryGetRootRequested>(_onGetRootRequested);
    on<CategoryGetChildrenRequested>(_onGetChildrenRequested);
    on<CategoryCreateRequested>(_onCreateRequested);
    on<CategoryUpdateRequested>(_onUpdateRequested);
    on<CategoryDeleteRequested>(_onDeleteRequested);
    on<CategorySearchChanged>(_onSearchChanged);
    on<CategoryClearMessages>(_onClearMessages);
    on<CategoryClearSelection>(_onClearSelection);
    on<CategoryCategoriesUpdated>(_onCategoriesUpdated);
    on<CategoryWatchFailed>(_onWatchFailed);
  }

  // تحميل جميع التصنيفات
  // Future<void> _onLoadRequested(
  //   CategoryLoadRequested event,
  //   Emitter<CategoryState> emit,
  // ) async {
  //   emit(state.copyWith(
  //     isLoading: true,
  //     errorMessage: null,
  //   ));

  //   try {
  //     final categories = await _getAllCategories();
  //     final roots = await _getRootCategories();

  //     emit(state.copyWith(
  //       categories: categories,
  //       filteredCategories: _filterCategories(
  //         categories,
  //         state.searchQuery,
  //       ),
  //       rootCategories: roots,
  //       isLoading: false,
  //     ));
  //   } catch (e) {
  //     emit(state.copyWith(
  //       isLoading: false,
  //       errorMessage: _errorText(e),
  //     ));
  //   }
  // }
  void _logInfo(String message) {
  developer.log(
    message,
    name: 'CategoryBloc',
    level: 800,
  );
}

void _logError(
  String message,
  Object error, [
  StackTrace? stackTrace,
]) {
  developer.log(
    message,
    name: 'CategoryBloc',
    level: 1000,
    error: error,
    stackTrace: stackTrace,
  );
}
Future<void> _onLoadRequested(
  CategoryLoadRequested event,
  Emitter<CategoryState> emit,
) async {
  _logInfo('بدء تحميل التصنيفات');

  emit(state.copyWith(
    isLoading: true,
    errorMessage: null,
  ));

  try {
    final categories = await _getAllCategories();
    final roots = await _getRootCategories();

    _logInfo(
      'تم جلب ${categories.length} تصنيف بنجاح',
    );

    _logInfo(
      'عدد التصنيفات الرئيسية: ${roots.length}',
    );

    for (final category in categories) {
      _logInfo(
        'Category: '
        'ID=${category.id}, '
        'Name=${category.name}, '
        'ParentID=${category.parentId}',
      );
    }

    emit(state.copyWith(
      categories: categories,
      filteredCategories: _filterCategories(
        categories,
        state.searchQuery,
      ),
      rootCategories: roots,
      isLoading: false,
    ));

    _logInfo('انتهى تحميل التصنيفات بنجاح');
  } catch (e, stackTrace) {
    _logError(
      'فشل تحميل التصنيفات',
      e,
      stackTrace,
    );

    emit(state.copyWith(
      isLoading: false,
      errorMessage: _errorText(e),
    ));
  }
}
  // الاستماع المباشر لتغييرات قاعدة البيانات
  Future<void> _onWatchRequested(
    CategoryWatchRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _categoriesSubscription?.cancel();

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    _categoriesSubscription = _watchAllCategories().listen(
      (categories) {
        add(CategoryEvent.categoriesUpdated(categories: categories));
      },
      onError: (Object error) {
        add(CategoryEvent.watchFailed(message: _errorText(error)));
      },
    );
  }

  // استقبال التصنيفات المحدثة من Stream
  void _onCategoriesUpdated(
    CategoryCategoriesUpdated event,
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
    CategoryGetByIdRequested event,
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
    CategoryGetRootRequested event,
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
    CategoryGetChildrenRequested event,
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
    CategoryCreateRequested event,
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
    CategoryUpdateRequested event,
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
    CategoryDeleteRequested event,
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
    CategorySearchChanged event,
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
    CategoryClearMessages event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  void _onClearSelection(
    CategoryClearSelection event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(selectedCategory: null));
  }

  // فشل مراقبة قاعدة البيانات
  void _onWatchFailed(
    CategoryWatchFailed event,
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
