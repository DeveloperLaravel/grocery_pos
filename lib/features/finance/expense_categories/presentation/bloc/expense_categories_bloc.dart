import '../../domain/entities/expense_category_input.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/expense_category.dart';
import '../../domain/usecases/expense_category_usecases.dart';

import 'expense_categories_event.dart';
import 'expense_categories_state.dart';

@injectable
class ExpenseCategoriesBloc
    extends Bloc<ExpenseCategoriesEvent, ExpenseCategoriesState> {
  final GetAllExpenseCategories _getAll;
  final GetParentExpenseCategories _getParents;
  final GetChildExpenseCategories _getChildren;
  final GetExpenseCategoryById _getById;

  final WatchExpenseCategories _watchCategories;

  final SearchExpenseCategories _searchCategories;

  final CreateExpenseCategory _create;
  final UpdateExpenseCategory _update;
  final DeleteExpenseCategory _delete;

  final ActivateExpenseCategory _activate;
  final DeactivateExpenseCategory _deactivate;

  void submitCategory({
    ExpenseCategory? loadedCategory,
    required String name,
    required String code,
    required String description,
    required String sortOrder,
    int? parentId,
    String? selectedIcon,
    String? selectedColor,
    required bool isActive,
  }) {
    if (state.isSaving) return;
    final c = CategoryInput.build(
      loadedCategory: loadedCategory,
      name: name,
      code: code,
      description: description,
      sortOrder: sortOrder,
      parentId: parentId,
      selectedIcon: selectedIcon,
      selectedColor: selectedColor,
      isActive: isActive,
    );
    add(
      loadedCategory == null
          ? ExpenseCategoriesEvent.create(c)
          : ExpenseCategoriesEvent.update(c),
    );
  }

  StreamSubscription? _subscription;

  ExpenseCategoriesBloc(
    this._getAll,
    this._getParents,
    this._getChildren,
    this._getById,
    this._watchCategories,
    this._searchCategories,
    this._create,
    this._update,
    this._delete,
    this._activate,
    this._deactivate,
  ) : super(const ExpenseCategoriesState()) {
    on<Started>(_onStarted);
    on<WatchCategories>(_onWatchCategories);
    on<SearchChanged>(_onSearchChanged);
    on<LoadDetails>(_onLoadDetails);
    on<Create>(_onCreate);
    on<Update>(_onUpdate);
    on<Delete>(_onDelete);
    on<Activate>(_onActivate);
    on<Deactivate>(_onDeactivate);
    on<LoadParents>(_onLoadParents);
    on<LoadChildren>(_onLoadChildren);
    on<CategoriesReceived>(_onCategoriesReceived);
    on<StreamFailed>(_onStreamFailed);
    on<ClearMessage>(_onClearMessage);
  }

  // =====================================================
  // START
  // =====================================================

  Future<void> _onStarted(
    Started event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getAll();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (categories) {
        emit(state.copyWith(isLoading: false, categories: categories));
      },
    );

    add(const ExpenseCategoriesEvent.watchCategories());
  }

  // =====================================================
  // WATCH
  // =====================================================

  Future<void> _onWatchCategories(
    WatchCategories event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    await _subscription?.cancel();

    _subscription = _watchCategories().listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (error) {
            add(ExpenseCategoriesEvent.streamFailed(error));
          },
          (categories) {
            add(ExpenseCategoriesEvent.categoriesReceived(categories));
          },
        );
      },
      onError: (error) {
        if (!isClosed) {
          add(ExpenseCategoriesEvent.streamFailed(error.toString()));
        }
      },
    );
  }
  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _onSearchChanged(
    SearchChanged event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    final keyword = event.keyword.trim();

    emit(state.copyWith(searchQuery: keyword));

    if (keyword.isEmpty) {
      final result = await _getAll();

      result.fold(
        (error) {
          emit(state.copyWith(errorMessage: error));
        },
        (categories) {
          emit(state.copyWith(categories: categories));
        },
      );

      return;
    }

    final result = await _searchCategories(keyword);

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (categories) {
        emit(state.copyWith(categories: categories));
      },
    );
  }

  List<ExpenseCategory> _filterCategories(
    List<ExpenseCategory> categories,
    String keyword,
  ) {
    if (keyword.isEmpty) return categories;

    final value = keyword.toLowerCase();

    return categories.where((category) {
      return category.name.toLowerCase().contains(value) ||
          category.code.toLowerCase().contains(value);
    }).toList();
  }

  // =====================================================
  // LOAD DETAILS
  // =====================================================
  void _onCategoriesReceived(
    CategoriesReceived event,
    Emitter<ExpenseCategoriesState> emit,
  ) {
    emit(
      state.copyWith(
        categories: _filterCategories(event.categories, state.searchQuery),
        isLoading: false,
      ),
    );
  }

  void _onStreamFailed(
    StreamFailed event,
    Emitter<ExpenseCategoriesState> emit,
  ) {
    emit(state.copyWith(isLoading: false, errorMessage: event.message));
  }

  Future<void> _onLoadDetails(
    LoadDetails event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, selectedCategory: null, children: []));

    final result = await _getById(event.id);

    await result.fold(
      (error) async {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (category) async {
        if (category == null) {
          emit(
            state.copyWith(isLoading: false, errorMessage: 'التصنيف غير موجود'),
          );
          return;
        }

        final childrenResult = await _getChildren(category.id);

        childrenResult.fold(
          (error) {
            emit(
              state.copyWith(
                isLoading: false,
                selectedCategory: category,
                errorMessage: error,
              ),
            );
          },
          (children) {
            emit(
              state.copyWith(
                isLoading: false,
                selectedCategory: category,
                children: children,
              ),
            );
          },
        );
      },
    );
  }

  // =====================================================
  // LOAD PARENTS
  // =====================================================

  Future<void> _onLoadParents(
    LoadParents event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    final result = await _getParents();

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (parents) {
        emit(state.copyWith(parents: parents));
      },
    );
  }

  // =====================================================
  // LOAD CHILDREN
  // =====================================================

  Future<void> _onLoadChildren(
    LoadChildren event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    final result = await _getChildren(event.parentId);

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (children) {
        emit(state.copyWith(children: children));
      },
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _onCreate(
    Create event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _create(event.category);

    result.fold(
      (error) {
        emit(state.copyWith(isSaving: false, errorMessage: error));
      },
      (id) {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم إنشاء التصنيف بنجاح',
          ),
        );
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    Update event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _update(event.category);

    result.fold(
      (error) {
        emit(state.copyWith(isSaving: false, errorMessage: error));
      },
      (updated) {
        if (!updated) {
          emit(
            state.copyWith(isSaving: false, errorMessage: 'التصنيف غير موجود'),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تحديث التصنيف بنجاح',
          ),
        );
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    Delete event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    emit(
      state.copyWith(
        isDeleting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _delete(event.id);

    result.fold(
      (error) {
        emit(state.copyWith(isDeleting: false, errorMessage: error));
      },
      (deleted) {
        emit(
          state.copyWith(
            isDeleting: false,
            successMessage: deleted > 0
                ? 'تم حذف التصنيف بنجاح'
                : 'التصنيف غير موجود',
            selectedCategory: state.selectedCategory?.id == event.id
                ? null
                : state.selectedCategory,
          ),
        );
      },
    );
  }

  // =====================================================
  // ACTIVATE
  // =====================================================

  Future<void> _onActivate(
    Activate event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    final result = await _activate(event.id);

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (count) {
        emit(
          state.copyWith(
            successMessage: count > 0
                ? 'تم تفعيل التصنيف'
                : 'التصنيف غير موجود',
          ),
        );
      },
    );
  }

  // =====================================================
  // DEACTIVATE
  // =====================================================

  Future<void> _onDeactivate(
    Deactivate event,
    Emitter<ExpenseCategoriesState> emit,
  ) async {
    final result = await _deactivate(event.id);

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (count) {
        emit(
          state.copyWith(
            successMessage: count > 0
                ? 'تم تعطيل التصنيف'
                : 'التصنيف غير موجود',
          ),
        );
      },
    );
  }

  // =====================================================
  // CLEAR MESSAGE
  // =====================================================

  void _onClearMessage(
    ClearMessage event,
    Emitter<ExpenseCategoriesState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}

extension CategoryView on ExpenseCategoriesState {
  Map<int, String> optionsFor(int? current) => {
    for (final item in categories)
      if (item.isActive || item.id == current) item.id: item.name,
  };
  int get activeCount => categories.where((c) => c.isActive).length;
  int get inactiveCount => categories.length - activeCount;
  Iterable<ExpenseCategory> eligibleParents(int? id) =>
      parents.where((c) => c.id != id);
}
