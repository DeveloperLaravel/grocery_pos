import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/count_store.dart';
import '../../domain/usecases/stock_count_crud_usecases.dart';
import '../../domain/usecases/stock_count_query_usecases.dart';

typedef CountSetupState = ({
  List<CountStore> stores,
  int? selected,
  bool loading,
  bool saving,
  bool created,
  String? error,
});

class CountSetupCubit extends Cubit<CountSetupState> {
  final StockCountQueryUseCases query;
  final StockCountCrudUseCases crud;

  CountSetupCubit(this.query, this.crud)
      : super((stores: const <CountStore>[], selected: null, loading: true,
          saving: false, created: false, error: null));

  void _ready(List<CountStore> stores, int? selected, {String? error}) {
    if (isClosed) return;
    emit((stores: stores, selected: selected, loading: false, saving: false,
        created: false, error: error));
  }

  Future<void> load() async {
    if (state.saving || state.created) return;
    emit((stores: const <CountStore>[], selected: null, loading: true,
        saving: false, created: false, error: null));
    try {
      final stores = await query.activeStores();
      _ready(stores, stores.length == 1 ? stores.single.id : null,
          error: stores.isEmpty ? 'لا يوجد مخزن نشط. فعّل مخزنًا من صفحة المخازن.' : null);
    } catch (_) {
      _ready(const [], null, error: 'تعذّر تحميل المخازن. أعد المحاولة.');
    }
  }

  void selectStore(int? id) {
    if (state.saving || !state.stores.any((s) => s.id == id)) return;
    _ready(state.stores, id);
  }

  Future<void> save(String number, DateTime date, bool blind, bool freeze) async {
    if (state.saving || state.loading || state.created) return;
    final id = state.selected;
    final stores = state.stores;
    if (id == null || !stores.any((s) => s.id == id)) {
      _ready(stores, null, error: 'اختر المخزن أولًا.');
      return;
    }
    if (number.trim().isEmpty || number.trim().length > 50) {
      _ready(stores, id, error: 'أدخل رقم جرد من 1 إلى 50 حرفًا.');
      return;
    }
    emit((stores: stores, selected: id, loading: false, saving: true,
        created: false, error: null));
    final result = await crud.create(
      countNumber: number.trim(), storeId: id, countDate: date,
      isBlindCount: blind, freezeStock: freeze,
    );
    if (isClosed) return;
    result.fold<void>((failure) {
      final reason = failure.toString();
      if (reason.contains('لم يعد متاحًا')) {
        _ready(const [], null, error: 'المخزن لم يعد نشطًا. حدّث قائمة المخازن.');
      } else {
        _ready(stores, id, error: reason.contains('UNIQUE')
            ? 'رقم الجرد مستخدم. أدخل رقمًا آخر.'
            : 'تعذّر إنشاء الجرد. راجع البيانات وأعد المحاولة.');
      }
    }, (_) {
      emit((stores: stores, selected: id, loading: false, saving: false,
          created: true, error: null));
    });
  }
}
