import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/injection.dart';
import '../../core/staff/access.dart' show StaffSession;
import '../../features/menu_settings/presentation/bloc/menu_cubit.dart';
import '../../features/menu_settings/domain/entities/menu_order.dart';
import 'sections.dart';
export '../../features/menu_settings/domain/entities/menu_order.dart';
export '../../features/menu_settings/presentation/bloc/menu_cubit.dart';

MenuOrder get currentMenu => getIt.isRegistered<MenuCubit>()
    ? getIt<MenuCubit>().state.order
    : MenuOrder.defaults;
MenuOrder visibleMenu(MenuOrder order) {
  if (!getIt.isRegistered<StaffSession>()) return order;
  final session = getIt<StaffSession>();
  if (session.admin) return order;
  final groups = [
    for (final group in order.groups)
      Section(
        group.title,
        group.items.where((item) => session.allows(item.path)).toList(),
      ),
  ];
  return MenuOrder(
    groups.where((g) => g.items.isNotEmpty).toList(),
    order.shortcuts,
  );
}

class MenuBuilder extends StatelessWidget {
  final Widget Function(BuildContext, MenuOrder) builder;
  const MenuBuilder(this.builder, {super.key});
  @override
  Widget build(BuildContext context) {
    Widget render(BuildContext context, MenuOrder order) {
      final visible = visibleMenu(order);
      return visible.groups.isEmpty
          ? const SizedBox.shrink()
          : builder(context, visible);
    }

    if (!getIt.isRegistered<MenuCubit>()) return render(context, currentMenu);
    return BlocSelector<MenuCubit, MenuState, MenuOrder>(
      bloc: getIt<MenuCubit>(),
      selector: (state) => state.order,
      builder: render,
    );
  }
}
