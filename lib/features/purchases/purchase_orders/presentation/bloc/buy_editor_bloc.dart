import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:grocery_pos/features/master_data/suppliers/domain/entities/supplier.dart';
import 'package:grocery_pos/features/master_data/suppliers/domain/usecases/supplier_usecases.dart';
import '../../domain/entities/order_policy.dart';
import '../../domain/entities/purchase_item.dart';
import '../../domain/entities/purchase_order.dart';
import '../../domain/usecases/purchase_order_crud_usecases.dart';
part 'buy_editor_bloc.freezed.dart';

@freezed
sealed class BuyEditorEvent with _$BuyEditorEvent {
  const factory BuyEditorEvent.open(int? id) = _Open;
  const factory BuyEditorEvent.line(int? index, PurchaseItem? item) = _Line;
  const factory BuyEditorEvent.save(OrderFields fields, bool approve) = _Save;
}

@freezed
abstract class BuyEditorState with _$BuyEditorState {
  const factory BuyEditorState({
    @Default(false) bool ready,
    @Default(false) bool busy,
    @Default(false) bool saved,
    String? error,
    PurchaseOrder? original,
    @Default([]) List<Supplier> suppliers,
    @Default([]) List<PurchaseItem> items,
  }) = _BuyEditorState;
}

@injectable
class BuyEditorBloc extends Bloc<BuyEditorEvent, BuyEditorState> {
  BuyEditorBloc(
    SupplierQueryUseCases suppliers,
    GetPurchaseOrderById load,
    InsertPurchaseOrder create,
    UpdatePurchaseOrder edit,
  ) : super(const BuyEditorState()) {
    on<_Open>((e, emit) async {
      if (state.busy) return;
      emit(const BuyEditorState(busy: true));
      final result = await suppliers.getActive().run();
      final active = result.fold<List<Supplier>?>((_) => null, (v) => v);
      if (active == null || active.isEmpty) {
        emit(
          BuyEditorState(
            error: active == null
                ? 'تعذر تحميل الموردين'
                : 'أضف مورداً نشطاً أولاً من صفحة الموردين',
          ),
        );
        return;
      }
      PurchaseOrder? old;
      if (e.id != null) {
        final found = await load(e.id!);
        old = found.fold<PurchaseOrder?>((_) => null, (v) => v);
        if (old == null || !old.canEdit) {
          emit(const BuyEditorState(error: 'تعذر فتح المسودة. حدّث القائمة'));
          return;
        }
      }
      emit(
        BuyEditorState(
          ready: true,
          original: old,
          suppliers: active,
          items: old?.items ?? const [],
        ),
      );
    });
    on<_Line>((e, emit) {
      if (state.busy || !state.ready) return;
      final next = state.items.toList();
      if (e.index == null) {
        if (e.item != null) next.add(e.item!);
      } else if (e.item == null) {
        next.removeAt(e.index!);
      } else {
        next[e.index!] = e.item!;
      }
      emit(state.copyWith(items: next, error: null));
    });
    on<_Save>((e, emit) async {
      if (!state.ready || state.busy || state.saved) return;
      emit(state.copyWith(busy: true, error: null));
      try {
        if (!state.suppliers.any((s) => s.id == e.fields.supplierId)) {
          throw StateError('اختر مورداً نشطاً');
        }
        final order = OrderPolicy.compose(
          state.original,
          e.fields,
          state.items,
          e.approve,
        );
        String? error;
        if (state.original == null) {
          final saved = await create(order);
          error = saved.fold<String?>(
            (msg) => msg,
            (id) => id > 0 ? null : 'تعذر إنشاء الأمر',
          );
        } else {
          final saved = await edit(order);
          error = saved.fold<String?>(
            (msg) => msg,
            (ok) => ok ? null : 'تعذر تعديل المسودة',
          );
        }
        emit(state.copyWith(busy: false, saved: error == null, error: error));
      } on StateError catch (err) {
        emit(state.copyWith(busy: false, error: err.message));
      } on ArgumentError {
        emit(
          state.copyWith(
            busy: false,
            error: 'راجع المبالغ حتى ثلاث منازل عشرية',
          ),
        );
      }
    });
  }
}
