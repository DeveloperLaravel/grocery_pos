import 'package:grocery_pos/core/widgets/workspace_banner.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/di/injection.dart';
import '../../app/navigation/sections.dart';

import '../../features/developer/domain/repositories/developer.dart';

class MainShellPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final String path;
  const MainShellPage({
    super.key,
    required this.navigationShell,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    final settings = path == '/manage/settings';
    // Longer paths identify a tab before its parent (e.g. /products/barcodes).
    var group = sections.first;
    var selected = group.items.first;
    var longest = 0;
    for (final section in sections) {
      for (final item in section.items) {
        if ((path == item.path || path.startsWith('${item.path}/')) &&
            item.path.length > longest) {
          longest = item.path.length;
          selected = item;
          group = section;
        }
      }
    }
    final detail = path != selected.path;
    final colors = Theme.of(context).colorScheme;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        drawer: settings
            ? null
            : Drawer(child: SafeArea(child: _Menu(group, true))),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, size) {
              final home = path == '/home';
              final wide = size.maxWidth >= (home ? 1024 : 1080);
              final compact = size.maxWidth < 760;
              return Row(
                children: [
                  if (!settings && wide) ...[
                    if (home)
                      SizedBox(width: 164, child: _HomeRail())
                    else
                      SizedBox(width: 232, child: _Menu(group, false)),
                    const VerticalDivider(width: 1),
                  ],
                  Expanded(
                    key: const ValueKey('shell-body'),
                    child: Column(
                      children: [
                        if (!settings) ...[
                          if (const bool.fromEnvironment('DEVELOPER_BUILD'))
                            FutureBuilder<bool>(
                              future: getIt<DeveloperGuard>().allows(
                                Permission.dashboard,
                              ),
                              builder: (context, result) => result.data == true
                                  ? TextButton.icon(
                                      onPressed: () => context.go('/developer'),
                                      icon: const Icon(Icons.developer_mode),
                                      label: const Text(
                                        'العودة إلى لوحة المطور',
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          Material(
                            color: colors.surface,
                            child: Row(
                              children: [
                                if (!wide)
                                  IconButton(
                                    tooltip: 'الأقسام',
                                    onPressed: () =>
                                        Scaffold.of(context).openDrawer(),
                                    icon: const Icon(Icons.menu_rounded),
                                  )
                                else
                                  const SizedBox(width: 16),
                                if (detail)
                                  IconButton(
                                    tooltip: 'رجوع',
                                    onPressed: () {
                                      if (context.canPop()) {
                                        context.pop();
                                      } else {
                                        context.go(selected.path);
                                      }
                                    },
                                    icon: const Icon(Icons.arrow_back),
                                  ),
                                if (compact ||
                                    group.items.length == 1 ||
                                    detail)
                                  Expanded(
                                    child: Text(
                                      group.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 17,
                                      ),
                                    ),
                                  )
                                else
                                  Expanded(child: _Tabs(group, selected)),
                                IconButton(
                                  tooltip: 'ابحث عن أمر أو قسم',
                                  icon: const Icon(Icons.search_rounded),
                                  onPressed: () => _guide(context),
                                ),
                                IconButton(
                                  tooltip: 'دليل ${group.title}',
                                  icon: Icon(
                                    Icons.lightbulb_outline_rounded,
                                    color: colors.tertiary,
                                  ),
                                  onPressed: () =>
                                      _guide(context, group, selected),
                                ),
                                const SizedBox(width: 4),
                              ],
                            ),
                          ),
                          if (compact && group.items.length > 1 && !detail)
                            Material(
                              color: colors.surface,
                              child: _Tabs(group, selected),
                            ),
                          const Divider(height: 1),
                        ],
                        Expanded(
                          key: const ValueKey('shell-navigation'),
                          child: KeyedSubtree(
                            key: const ValueKey('branch-host'),
                            child: navigationShell,
                          ),
                        ),
                        if (home && !wide)
                          NavigationBar(
                            height: 68,
                            onDestinationSelected: (index) {
                              if (index == 1) context.go('/pos');
                              if (index == 2) context.go('/products');
                              if (index == 3) Scaffold.of(context).openDrawer();
                            },
                            destinations: const [
                              NavigationDestination(
                                icon: Icon(Icons.home_outlined),
                                label: 'الرئيسية',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.point_of_sale),
                                label: 'البيع',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.inventory_2_outlined),
                                label: 'المنتجات',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.menu_rounded),
                                label: 'المزيد',
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  final Section section;
  final Destination selected;
  const _Tabs(this.section, this.selected);

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.primary;
    return DefaultTabController(
      key: ValueKey(selected.path),
      initialIndex: section.items.indexOf(selected),
      length: section.items.length,
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelColor: ink,
        dividerColor: ink.withAlpha(0),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: ink.withAlpha(26),
        ),
        indicatorPadding: const EdgeInsets.symmetric(
          vertical: 4,
          horizontal: 2,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: 13),
        onTap: (i) {
          final target = section.items[i];
          if (target != selected) context.go(target.path);
        },
        tabs: [
          for (final item in section.items)
            Tab(
              child: Tooltip(
                message: item.tip,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, size: 19),
                    const SizedBox(width: 7),
                    Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  final Section current;
  final bool drawer;
  const _Menu(this.current, this.drawer);

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(19),
              gradient: workspaceGradient(c),
            ),
            child: Row(
              children: [
                Icon(Icons.storefront_rounded, color: c.onPrimary, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'إدارة المتجر',
                    style: TextStyle(
                      color: c.onPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final section in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: ListTile(
                selected: section == current,
                selectedColor: c.onPrimary,
                selectedTileColor: c.primary,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                leading: Icon(section.items.first.icon),
                horizontalTitleGap: 10,
                title: Text(
                  section.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onTap: () {
                  final router = GoRouter.of(context);
                  if (drawer) Navigator.pop(context);
                  router.go(section.items.first.path);
                },
              ),
            ),
        ],
      ),
    );
  }
}

String _normalize(String text) => text
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll(RegExp('[ً-ْـ]'), '')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .trim();

bool _matches(Section section, Destination item, String query) {
  final words = _normalize('${section.title} ${item.name} ${item.tip}');
  return query
      .split(RegExp(r'\s+'))
      .every(
        (word) =>
            words.contains(word) ||
            (word.startsWith('ال') &&
                word.length > 3 &&
                words.contains(word.substring(2))),
      );
}

Future<void> _guide(
  BuildContext context, [
  Section? group,
  Destination? active,
]) async {
  var query = '';
  final path = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheet) => Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(sheet).bottom),
        child: FractionallySizedBox(
          heightFactor: .85,
          child: StatefulBuilder(
            builder: (ctx, update) {
              final items = [
                for (final section in (group == null ? sections : [group]))
                  for (final item in section.items)
                    if (_matches(section, item, query)) item,
              ];
              if (active != null && items.remove(active)) {
                items.insert(0, active);
              }
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.tips_and_updates_outlined,
                          color: Theme.of(context).colorScheme.tertiary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            group == null
                                ? 'البحث في الأوامر'
                                : 'دليل ${group.title}',
                            style: Theme.of(ctx).textTheme.titleMedium,
                          ),
                        ),
                        CloseButton(onPressed: () => Navigator.pop(sheet)),
                      ],
                    ),
                  ),
                  if (group == null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                      child: TextField(
                        autofocus: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'جرّب الدفعات أو الجرد أو الطباعة',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) =>
                            update(() => query = _normalize(value)),
                      ),
                    ),
                  Expanded(
                    child: items.isEmpty
                        ? const Center(
                            child: Text('لم نجد هذا الأمر. جرّب كلمة أقصر.'),
                          )
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            itemCount: items.length,
                            itemBuilder: (_, i) {
                              final item = items[i];
                              return ListTile(
                                leading: Icon(item.icon),
                                title: Text(
                                  item == active
                                      ? '${item.name} • القسم الحالي'
                                      : item.name,
                                ),
                                subtitle: Text(item.tip),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 15,
                                ),
                                onTap: () => Navigator.pop(sheet, item.path),
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
  if (context.mounted && path != null) context.go(path);
}

class _HomeRail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Material(
      color: c.primary,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        children: [
          Icon(Icons.shopping_basket_outlined, size: 42, color: c.onPrimary),
          const SizedBox(height: 20),
          for (final section in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                selected: section.items.first.path == '/home',
                selectedTileColor: c.primaryContainer,
                selectedColor: c.onPrimaryContainer,
                textColor: c.onPrimary,
                iconColor: c.onPrimary,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                horizontalTitleGap: 6,
                minLeadingWidth: 22,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                leading: Icon(section.items.first.icon, size: 21),
                title: Text(
                  section.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                onTap: () => context.go(section.items.first.path),
              ),
            ),
        ],
      ),
    );
  }
}
