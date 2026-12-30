import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/app/navigation/menu_order.dart';
import 'package:grocery_pos/app/navigation/sections.dart';

void main() {
  const start = MenuOrder.defaults;
  test('move a route across groups and read the saved order', () {
    final rows = start.pageRows;
    final from = rows.indexWhere((e) => e is Destination && e.path == '/customers');
    final gap = rows.indexWhere((e) => e is Destination && e.path == '/pos');
    final moved = start.move(1, from, gap)!;
    final restored = MenuOrder.decode(moved.encode());
    expect(restored.groups.firstWhere((g) => sectionKey(g) == '/pos')
        .items.first.path, '/customers');
    expect(restored.encode(), moved.encode());
  });
  test('all accepted drops preserve routes and nonempty groups', () {
    final paths = sections.expand((s) => s.items).map((d) => d.path).toList()..sort();
    final rows = start.pageRows;
    for (int i = 0; i < rows.length; i++) {
      for (int j = 0; j <= rows.length; j++) {
        final next = start.move(1, i, j);
        if (next == null) continue;
        final restored = MenuOrder.decode(next.encode());
        expect(restored.groups.every((s) => s.items.isNotEmpty), isTrue);
        expect(restored.groups.expand((s) => s.items).map((d) => d.path).toList()..sort(), paths);
        expect(restored.encode(), next.encode());
      }
    }
  });
  test('sidebar, settings and corrupt preferences', () {
    final next = start.move(0, 0, sections.length)!.move(2, 0, shortcutKeys.length)!;
    final saved = MenuOrder.decode(next.encode());
    expect(saved.groups.last.title, sections.first.title);
    expect(saved.shortcuts.last, shortcutKeys.first);
    expect(MenuOrder.decode('bad json'), same(start));
  });
}
