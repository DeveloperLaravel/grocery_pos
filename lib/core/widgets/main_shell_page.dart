import '../../app/navigation/menu_order.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import 'store_sidebar.dart';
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
  Widget build(BuildContext context) => ValueListenableBuilder<MenuOrder>(
    valueListenable: MenuOrders.current,
    builder: (context, order, _) => _ordered(context, order),
  );

  Widget _ordered(BuildContext context, MenuOrder order) {
    final settings = path == '/manage/settings';
    // Longer paths identify a tab before its parent (e.g. /products/barcodes).
    var group = order.groups.firstWhere((s) => s.items.any((d) => d.path == '/home'));
    var selected = group.items.first;
    var longest = 0;
    for (final section in order.groups) {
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
      textDirection: context.storeEnglish
          ? TextDirection.ltr
          : TextDirection.rtl,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        drawer: settings
            ? null
            : Drawer(
                child: SafeArea(
                  child: StoreSidebar(current: group, drawer: true),
                ),
              ),
        body: SafeArea(
          child: Builder(
            builder: (context) {
              // Keep the keyed branch navigators in the normal build phase.
              final width = MediaQuery.sizeOf(context).width;
              final home = path == '/home';
              final wide = width >= (home ? 1024 : 1080);
              final compact = width < 760;
              return Row(
                children: [
                  if (!settings && wide) ...[
                    SizedBox(
                      width: StoreSidebar.width,
                      child: StoreSidebar(current: group),
                    ),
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
                                      label: Text(
                                        context.ui('العودة إلى لوحة المطور'),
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
                                    tooltip: context.ui('الأقسام'),
                                    onPressed: () =>
                                        Scaffold.of(context).openDrawer(),
                                    icon: const Icon(Icons.menu_rounded),
                                  )
                                else
                                  const SizedBox(width: 16),
                                if (detail)
                                  IconButton(
                                    tooltip: context.ui('رجوع'),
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
                                      context.ui(group.title),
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
                                  tooltip: context.ui('حسابي وتسجيل الخروج'),
                                  icon: const Icon(
                                    Icons.account_circle_outlined,
                                  ),
                                  onPressed: () => context.go('/staff'),
                                ),
                                IconButton(
                                  tooltip: context.ui('ابحث عن أمر أو قسم'),
                                  icon: const Icon(Icons.search_rounded),
                                  onPressed: () => _guide(context),
                                ),
                                IconButton(
                                  tooltip:
                                      '${context.ui('دليل')} ${context.ui(group.title)}',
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
                              if (index == 1) context.push<void>('/pos/start');
                              if (index == 2) context.go('/products');
                              if (index == 3) Scaffold.of(context).openDrawer();
                            },
                            destinations: [
                              NavigationDestination(
                                icon: const Icon(Icons.home_outlined),
                                label: context.ui('الرئيسية'),
                              ),
                              NavigationDestination(
                                icon: const Icon(Icons.point_of_sale),
                                label: context.ui('البيع'),
                              ),
                              NavigationDestination(
                                icon: const Icon(Icons.inventory_2_outlined),
                                label: context.ui('المنتجات'),
                              ),
                              NavigationDestination(
                                icon: const Icon(Icons.menu_rounded),
                                label: context.ui('المزيد'),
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
      key: ValueKey('${selected.path}:${section.items.map((item) => item.path).join("|")}'),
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
                message: context.ui(item.tip),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, size: 19),
                    const SizedBox(width: 7),
                    Text(
                      context.ui(item.name),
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

String _normalize(String text) => text
    .toLowerCase()
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll(RegExp('[ً-ْـ]'), '')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .trim();

bool _matches(Section section, Destination item, String query) {
  final words = _normalize(
    '${section.title} ${item.name} ${item.tip} ${storeEnglishLabel(section.title)} ${storeEnglishLabel(item.name)} ${storeEnglishLabel(item.tip)}',
  );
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
      textDirection: context.storeEnglish
          ? TextDirection.ltr
          : TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(sheet).bottom),
        child: FractionallySizedBox(
          heightFactor: .85,
          child: StatefulBuilder(
            builder: (ctx, update) {
              final items = [
                for (final section in (group == null ? MenuOrders.current.value.groups : [group]))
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
                                ? context.ui('البحث في الأوامر')
                                : '${context.ui('دليل')} ${context.ui(group.title)}',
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
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: context.ui(
                            'جرّب الدفعات أو الجرد أو الطباعة',
                          ),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) =>
                            update(() => query = _normalize(value)),
                      ),
                    ),
                  Expanded(
                    child: items.isEmpty
                        ? Center(
                            child: Text(
                              context.ui('لم نجد هذا الأمر. جرّب كلمة أقصر.'),
                            ),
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
                                      ? '${context.ui(item.name)} • ${context.ui('القسم الحالي')}'
                                      : context.ui(item.name),
                                ),
                                subtitle: Text(context.ui(item.tip)),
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
  if (context.mounted &&
      path != null &&
      GoRouter.of(context).routeInformationProvider.value.uri.path != path) {
    context.go(path);
  }
}
