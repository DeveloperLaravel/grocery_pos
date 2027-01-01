import 'package:injectable/injectable.dart';
import '../entities/menu_order.dart';
import '../repositories/menu_repository.dart';

@lazySingleton
class ArrangeMenu {
  final MenuRepository repo;
  ArrangeMenu(this.repo);
  MenuOrder read() => repo.read();
  Future<void> save(MenuOrder order) => repo.save(order);
  MenuOrder? move(
    MenuOrder draft,
    int tab,
    int from,
    int gap,
    Set<String> available,
  ) {
    if (tab != 2) return draft.move(tab, from, gap);
    final visible = draft.shortcuts.where(available.contains).toList();
    if (from < 0 || from >= visible.length || gap < 0 || gap > visible.length) {
      return null;
    }
    final item = visible.removeAt(from);
    visible.insert(gap > from ? gap - 1 : gap, item);
    var i = 0;
    return MenuOrder(draft.groups, [
      for (final key in draft.shortcuts)
        if (available.contains(key)) visible[i++] else key,
    ]);
  }
}
