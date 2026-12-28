import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/repositories/developer.dart';
part 'developer_cubit.freezed.dart';

@freezed
abstract class DeveloperState with _$DeveloperState {
  const factory DeveloperState(
      {PanelInfo? info,
      @Default(<Permission>{}) Set<Permission> permissions,
      Permission? selected,
      String? result,
      @Default(true) bool loading,
      @Default(false) bool denied,
      @Default(false) bool compact}) = _DeveloperState;
}

@injectable
class DeveloperCubit extends Cubit<DeveloperState> with WidgetsBindingObserver {
  DeveloperCubit(this.guard) : super(const DeveloperState()) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      refresh(this.state.selected);
    }
  }

  @override
  Future<void> close() {
    _expiry?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }

  Timer? _expiry;
  final DeveloperGuard guard;
  int _generation = 0;
  Future<void> refresh([Permission? section, bool? compact]) async {
    final id = ++_generation;
    emit(state.copyWith(loading: true, result: null, selected: section));
    final info = await guard.panel();
    final permissions = info?.license.permissions ?? <Permission>{};
    if (isClosed || id != _generation) return;
    final allowed = permissions.contains(Permission.dashboard);
    final selected = permissions.contains(section) ? section : null;
    String? result;
    if (selected != null && selected != Permission.settings) {
      try {
        result = await guard.inspect(selected);
      } catch (_) {
        result = 'تعذر تحميل البيانات. أعد التحقق من الصلاحيات.';
      }
    }
    if (!isClosed && id == _generation) {
      _expiry?.cancel();
      if (info != null) {
        final remaining = info.license.expires.difference(DateTime.now());
        if (remaining <= Duration.zero) {
          emit(const DeveloperState(loading: false, denied: true));
          return;
        }
        _expiry = Timer(remaining, () {
          if (!isClosed) refresh(state.selected);
        });
      }
      emit(DeveloperState(
          info: info,
          permissions: permissions,
          selected: selected,
          loading: false,
          denied: !allowed,
          result: result,
          compact: permissions.contains(Permission.settings) &&
              (compact ?? state.compact)));
    }
  }
}
