
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';



import '../../domain/entities/discount_rule.dart';
import '../../domain/usecases/delete_discount_rule.dart';
import '../../domain/usecases/get_active_discount_rules.dart';
import '../../domain/usecases/get_discount_rule_by_code.dart';
import '../../domain/usecases/get_discount_rule_by_id.dart';
import '../../domain/usecases/get_discount_rules.dart';
import '../../domain/usecases/get_discount_rules_by_product.dart';
import '../../domain/usecases/insert_discount_rule.dart';
import '../../domain/usecases/search_discount_rules.dart';
import '../../domain/usecases/set_discount_rule_active.dart';
import '../../domain/usecases/update_discount_rule.dart';
import '../../domain/usecases/watch_active_discount_rules.dart';
import '../../domain/usecases/watch_discount_rules.dart';
import 'discount_rules_event.dart';
import 'discount_rules_state.dart';

@injectable
class DiscountRulesBloc
    extends Bloc<DiscountRulesEvent, DiscountRulesState> {
  final GetDiscountRules _getDiscountRules;
  final WatchDiscountRules _watchDiscountRules;
  final GetDiscountRuleById _getDiscountRuleById;
  final GetDiscountRuleByCode _getDiscountRuleByCode;
  final GetActiveDiscountRules _getActiveDiscountRules;
  final WatchActiveDiscountRules _watchActiveDiscountRules;
  final GetDiscountRulesByProduct _getDiscountRulesByProduct;
  final SearchDiscountRules _searchDiscountRules;
  final InsertDiscountRule _insertDiscountRule;
  final UpdateDiscountRule _updateDiscountRule;
  final SetDiscountRuleActive _setDiscountRuleActive;
  final DeleteDiscountRule _deleteDiscountRule;

  StreamSubscription<List<DiscountRule>>? _subscription;

  int _watchGeneration = 0;

  DiscountRulesBloc(
    this._getDiscountRules,
    this._watchDiscountRules,
    this._getDiscountRuleById,
    this._getDiscountRuleByCode,
    this._getActiveDiscountRules,
    this._watchActiveDiscountRules,
    this._getDiscountRulesByProduct,
    this._searchDiscountRules,
    this._insertDiscountRule,
    this._updateDiscountRule,
    this._setDiscountRuleActive,
    this._deleteDiscountRule,
  ) : super(const DiscountRulesState()) {
    on<DiscountRulesEvent>((event, emit) async {
      await event.map(
        load: (_) => _onLoad(emit),
        watch: (_) => _onWatch(emit),
        getById: (e) => _onGetById(e.id, emit),
        getByCode: (e) => _onGetByCode(e.code, emit),
        loadActive: (_) => _onLoadActive(emit),
        watchActive: (_) => _onWatchActive(emit),
        getByProduct: (e) => _onGetByProduct(e.productId, emit),
        search: (e) => _onSearch(e.query, emit),
        insert: (e) => _onInsert(e.rule, emit),
        update: (e) => _onUpdate(e.id, e.rule, emit),
        setActive: (e) => _onSetActive(
          e.id,
          e.active,
          emit,
        ),
        delete: (e) => _onDelete(e.id, emit),
        watchUpdated: (e) => _onWatchUpdated(e.rules, emit),
        watchError: (e) => _onWatchError(e.message, emit),
        clear: (_) => _onClear(emit),
      );
    });
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoad(
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _getDiscountRules().run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          rules: rules,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _onWatch(
    Emitter<DiscountRulesState> emit,
  ) async {
    await _subscription?.cancel();

    final generation = ++_watchGeneration;

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    final result = await _getDiscountRules().run();

    if (isClosed || generation != _watchGeneration) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isWatching: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          rules: rules,
          isWatching: true,
          errorMessage: null,
        ));
      },
    );

    _subscription = _watchDiscountRules().listen(
      (rules) {
        if (!isClosed && generation == _watchGeneration) {
          add(DiscountRulesEvent.watchUpdated(rules));
        }
      },
      onError: (Object error) {
        if (!isClosed && generation == _watchGeneration) {
          add(DiscountRulesEvent.watchError(error.toString()));
        }
      },
    );
  }

  // =====================================================
  // WATCH ACTIVE
  // =====================================================

  Future<void> _onWatchActive(
    Emitter<DiscountRulesState> emit,
  ) async {
    await _subscription?.cancel();

    final generation = ++_watchGeneration;

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    final result = await _getActiveDiscountRules().run();

    if (isClosed || generation != _watchGeneration) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isWatching: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          activeRules: rules,
          isWatching: true,
          errorMessage: null,
        ));
      },
    );

    _subscription = _watchActiveDiscountRules().listen(
      (rules) {
        if (!isClosed && generation == _watchGeneration) {
          add(DiscountRulesEvent.watchUpdated(rules));
        }
      },
      onError: (Object error) {
        if (!isClosed && generation == _watchGeneration) {
          add(DiscountRulesEvent.watchError(error.toString()));
        }
      },
    );
  }

  Future<void> _onWatchUpdated(
    List<DiscountRule> rules,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      rules: rules,
      activeRules: rules,
      errorMessage: null,
    ));
  }

  Future<void> _onWatchError(
    String message,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(errorMessage: message));
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _onGetById(
    int id,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getDiscountRuleById(id).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rule) {
        emit(state.copyWith(
          selectedRule: rule,
          isLoading: false,
          errorMessage: rule == null
              ? 'قاعدة الخصم غير موجودة'
              : null,
        ));
      },
    );
  }

  // =====================================================
  // GET BY CODE
  // =====================================================

  Future<void> _onGetByCode(
    String code,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getDiscountRuleByCode(code).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rule) {
        emit(state.copyWith(
          selectedRule: rule,
          isLoading: false,
          errorMessage: rule == null
              ? 'كود الخصم غير موجود'
              : null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD ACTIVE
  // =====================================================

  Future<void> _onLoadActive(
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getActiveDiscountRules().run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          activeRules: rules,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // GET BY PRODUCT
  // =====================================================

  Future<void> _onGetByProduct(
    int productId,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getDiscountRulesByProduct(productId).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          productRules: rules,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _onSearch(
    String query,
    Emitter<DiscountRulesState> emit,
  ) async {
    if (query.trim().isEmpty) {
      emit(state.copyWith(searchResults: []));
      return;
    }

    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _searchDiscountRules(query).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (rules) {
        emit(state.copyWith(
          searchResults: rules,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // INSERT
  // =====================================================

  Future<void> _onInsert(
    DiscountRule rule,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _insertDiscountRule(rule).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (id) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تمت إضافة قاعدة الخصم بنجاح',
        ));

        await _refresh(emit);
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    int id,
    DiscountRule rule,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _updateDiscountRule(
      id: id,
      rule: rule,
    ).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (updated) async {
        if (!updated) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'قاعدة الخصم غير موجودة',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم تحديث قاعدة الخصم بنجاح',
        ));

        await _refresh(emit);
      },
    );
  }

  // =====================================================
  // SET ACTIVE
  // =====================================================

  Future<void> _onSetActive(
    int id,
    bool active,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _setDiscountRuleActive(
      id: id,
      active: active,
    ).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (updated) async {
        if (!updated) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'قاعدة الخصم غير موجودة',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: active
              ? 'تم تفعيل قاعدة الخصم'
              : 'تم إيقاف قاعدة الخصم',
        ));

        await _refresh(emit);
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    int id,
    Emitter<DiscountRulesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteDiscountRule(id).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (deleted) async {
        if (deleted == 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'قاعدة الخصم غير موجودة',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          selectedRule: state.selectedRule?.id == id
              ? null
              : state.selectedRule,
          successMessage: 'تم حذف قاعدة الخصم بنجاح',
        ));

        await _refresh(emit);
      },
    );
  }

  // =====================================================
  // REFRESH
  // =====================================================

  Future<void> _refresh(
    Emitter<DiscountRulesState> emit,
  ) async {
    if (isClosed) return;

    final results = await Future.wait([
      _getDiscountRules().run(),
      _getActiveDiscountRules().run(),
    ]);

    if (isClosed) return;

    final allResult = results[0];
    final activeResult = results[1];

    final allError = allResult.fold(
      (error) => error,
      (_) => null,
    );

    final activeError = activeResult.fold(
      (error) => error,
      (_) => null,
    );

    emit(state.copyWith(
      rules: allResult.fold(
        (_) => state.rules,
        (rules) => rules,
      ),
      activeRules: activeResult.fold(
        (_) => state.activeRules,
        (rules) => rules,
      ),
      errorMessage: allError ?? activeError,
    ));
  }

  // =====================================================
  // CLEAR
  // =====================================================

  Future<void> _onClear(
    Emitter<DiscountRulesState> emit,
  ) async {
    ++_watchGeneration;

    await _subscription?.cancel();

    _subscription = null;

    emit(const DiscountRulesState());
  }

  @override
  Future<void> close() async {
    ++_watchGeneration;
    await _subscription?.cancel();
    return super.close();
  }
}
