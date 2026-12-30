import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'sections.dart';

String sectionKey(Section section) =>
    sections.firstWhere((s) => s.title == section.title).items.first.path;

const settingsKey = '/manage/settings';
const shortcutKeys = [
  '/stores', 'terminals', 'registers', 'pos-settings', 'printing', '/staff', 'arrange', 'manage-data', 'device',
];

class MenuOrder {
  final List<Section> groups;
  final List<String> shortcuts;
  const MenuOrder(this.groups, this.shortcuts);
  static const defaults = MenuOrder(sections, shortcutKeys);

  // Paths identify existing destinations. Saved text can never create a route.
  factory MenuOrder.decode(String? value) {
    if (value == null) return defaults;
    try {
      final data = jsonDecode(value) as Map<String, dynamic>;
      final byKey = {for (final s in sections) sectionKey(s): s};
      final keys = <String>{
        for (final id in data['order'] as List)
          if (id is String && byKey.containsKey(id)) id,
        ...byKey.keys,
      };
      final buttons = <String>{
        for (final id in data['buttons'] as List)
          if (id is String && shortcutKeys.contains(id)) id,
        ...shortcutKeys,
      };
      final tabs = data['tabs'] as Map<String, dynamic>;
      final available = {
        for (final s in sections)
          if (sectionKey(s) != settingsKey)
            for (final item in s.items) item.path: item,
      };
      final lists = <String, List<Destination>>{};
      for (final key in keys) {
        if (key == settingsKey) continue;
        final list = lists[key] = <Destination>[];
        for (final path in (tabs[key] as List? ?? const [])) {
          final item = available.remove(path);
          if (item != null) list.add(item);
        }
      }
      for (final entry in lists.entries) {
        for (final item in byKey[entry.key]!.items) {
          if (available.containsKey(item.path)) entry.value.add(item);
        }
        if (entry.value.isEmpty) return defaults;
      }
      return MenuOrder([
        for (final key in keys)
          if (key == settingsKey) byKey[key]!
          else Section(byKey[key]!.title, List.unmodifiable(lists[key]!)),
      ], buttons.toList());
    } catch (_) {
      return defaults;
    }
  }

  String encode() => jsonEncode({
    'order': groups.map(sectionKey).toList(),
    'buttons': shortcuts,
    'tabs': {
      for (final s in groups) sectionKey(s): s.items.map((d) => d.path).toList(),
    },
  });

  List<Object> get pageRows => [
    for (final s in groups)
      if (sectionKey(s) != settingsKey) ...[s, ...s.items],
  ];

  // ReorderableListView.onReorder supplies the insertion gap before removal.
  MenuOrder? move(int tab, int from, int gap) {
    final List<Object> rows = tab == 0 ? [...groups] :
        tab == 1 ? pageRows : [...shortcuts];
    if (from < 0 || from >= rows.length || gap < 0 || gap > rows.length) return null;
    if (tab == 1 && rows[from] is Section) return null;
    final item = rows.removeAt(from);
    rows.insert(gap > from ? gap - 1 : gap, item);
    if (tab == 0) return MenuOrder(rows.cast<Section>(), shortcuts);
    if (tab == 2) return MenuOrder(groups, rows.cast<String>());
    if (rows.first is! Section) return null;
    final buckets = <String, List<Destination>>{};
    var key = '';
    for (final row in rows) {
      if (row is Section) {
        key = sectionKey(row);
        buckets[key] = [];
      } else {
        buckets[key]!.add(row as Destination);
      }
    }
    if (buckets.values.any((items) => items.isEmpty)) return null;
    return MenuOrder([
      for (final group in groups)
        if (sectionKey(group) == settingsKey) group
        else Section(group.title, List.unmodifiable(buckets[sectionKey(group)]!)),
    ], shortcuts);
  }
}

class MenuOrders {
  static const _key = bool.fromEnvironment('DEVELOPER_BUILD')
      ? 'menu_order_dev_v1' : 'menu_order_client_v1';
  static final current = ValueNotifier<MenuOrder>(
    GetIt.I.isRegistered<SharedPreferences>()
        ? MenuOrder.decode(GetIt.I<SharedPreferences>().getString(_key))
        : MenuOrder.defaults,
  );

  static Future<void> save(MenuOrder value) async {
    final prefs = GetIt.I<SharedPreferences>();
    try {
      if (!await prefs.setString(_key, value.encode())) throw StateError('save');
      current.value = value;
    } catch (_) {
      await prefs.reload();
      rethrow;
    }
  }
}
