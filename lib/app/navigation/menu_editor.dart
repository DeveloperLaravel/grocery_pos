import 'package:flutter/material.dart';
import '../../core/l10n/store_strings.dart';
import 'menu_order.dart';
import 'sections.dart';

Future<void> editMenus(BuildContext context, Map<String, (IconData, String)> buttons) =>
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _Editor(buttons),
    );

class _Editor extends StatefulWidget {
  final Map<String, (IconData, String)> buttons;
  const _Editor(this.buttons);
  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  MenuOrder draft = MenuOrders.current.value;
  bool saving = false;
  int tab = 0;
  String? error;
  String t(String ar, String en) => context.storeEnglish ? en : ar;

  Future<void> commit(MenuOrder? next) async {
    if (saving) return;
    if (next == null) {
      setState(() => error = t('ضع الصفحة تحت عنوان، واترك صفحة واحدة على الأقل في كل قسم.',
          'Drop below a heading and keep at least one page in each section.'));
      return;
    }
    setState(() { draft = next; saving = true; error = null; });
    try {
      await MenuOrders.save(next);
    } catch (_) {
      if (mounted) {
        draft = MenuOrders.current.value;
        error = t('تعذر الحفظ. رجعنا للترتيب المحفوظ.',
            'Save failed. The last saved order was restored.');
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Future<void> restore() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('استعادة ترتيب كل القوائم؟', 'Reset all menu positions?')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false),
              child: Text(t('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true),
              child: Text(t('استعادة', 'Reset'))),
        ],
      ),
    );
    if (mounted && confirm == true) await commit(MenuOrder.defaults);
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final visible = draft.shortcuts.where(widget.buttons.containsKey).toList();
    final List<Object> rows = tab == 0 ? [...draft.groups] :
        tab == 1 ? draft.pageRows : [...visible];
    final captions = [
      t('القائمة الرئيسية', 'Sidebar'),
      t('صفحات الأقسام', 'Pages'),
      t('أزرار الإعدادات', 'Settings'),
    ];
    void move(int from, int gap) {
      if (gap == from || gap == from + 1) return;
      if (tab != 2) {
        commit(draft.move(tab, from, gap));
        return;
      }
      final reordered = [...visible];
      final item = reordered.removeAt(from);
      reordered.insert(gap > from ? gap - 1 : gap, item);
      var i = 0;
      commit(MenuOrder(draft.groups, [
        for (final key in draft.shortcuts)
          if (widget.buttons.containsKey(key)) reordered[i++] else key,
      ]));
    }

    return PopScope(
      canPop: !saving,
      child: Dialog(
        insetPadding: const EdgeInsets.all(12),
        child: SizedBox(
          width: 670, height: 680,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(children: [
                  Icon(Icons.swap_vert_rounded, color: c.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(t('ترتيب القوائم', 'Arrange menus'),
                      style: Theme.of(context).textTheme.titleLarge)),
                  IconButton(tooltip: t('إغلاق', 'Close'),
                    onPressed: saving ? null : () => Navigator.pop(context),
                    icon: const Icon(Icons.close)),
                ]),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (int i = 0; i < captions.length; i++)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 6),
                        child: ChoiceChip(
                          label: Text(captions[i]), selected: tab == i,
                          onSelected: saving ? null : (_) => setState(() {
                            tab = i; error = null;
                          }),
                        ),
                      ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(error ?? (tab == 1
                      ? t('اسحب الصفحة من المقبض إلى الموضع المطلوب تحت أي قسم. أول صفحة تفتح عند اختيار القسم.',
                          'Drag a page under a heading. The first page opens when you select that section.')
                      : t('اسحب من المقبض أو استخدم الأسهم. يُحفظ كل تغيير تلقائيًا.',
                          'Drag the handle or use the arrows. Changes save automatically.')),
                    style: TextStyle(color: error == null ? c.onSurfaceVariant : c.error)),
                ),
                Expanded(
                  child: AbsorbPointer(
                    absorbing: saving,
                    child: ReorderableListView.builder(
                      key: ValueKey(tab),
                      buildDefaultDragHandles: false,
                      itemCount: rows.length,
                      // ignore: deprecated_member_use
                      onReorder: move,
                      itemBuilder: (ctx, i) {
                        final row = rows[i];
                        if (tab == 1 && row is Section) {
                          return Container(
                            key: ValueKey('heading-${sectionKey(row)}'),
                            margin: const EdgeInsets.only(top: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                            decoration: BoxDecoration(color: c.primaryContainer,
                                borderRadius: BorderRadius.circular(10)),
                            child: Text(context.ui(row.title),
                                style: TextStyle(color: c.onPrimaryContainer,
                                    fontWeight: FontWeight.bold)),
                          );
                        }
                        final String key;
                        final String label;
                        final IconData icon;
                        if (row is Section) {
                          key = sectionKey(row);
                          label = context.ui(row.title);
                          icon = sections.firstWhere((s) => s.title == row.title).items.first.icon;
                        } else if (row is Destination) {
                          key = row.path;
                          label = context.ui(row.name);
                          icon = row.icon;
                        } else {
                          key = row as String;
                          final spec = widget.buttons[key]!;
                          label = spec.$2;
                          icon = spec.$1;
                        }
                        return Material(
                          key: ValueKey('item-$key'),
                          color: c.surface,
                          child: Row(children: [
                            ReorderableDragStartListener(
                              index: i,
                              child: MouseRegion(cursor: SystemMouseCursors.grab,
                                child: SizedBox(width: 42, height: 56,
                                  child: Icon(Icons.drag_indicator, color: c.onSurfaceVariant))),
                            ),
                            Icon(icon, size: 20, color: c.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text(label)),
                            IconButton(
                              tooltip: t('تحريك لأعلى', 'Move up'),
                              onPressed: i <= (tab == 1 ? 1 : 0) ? null : () => move(i, i - 1),
                              icon: const Icon(Icons.arrow_upward_rounded, size: 19)),
                            IconButton(
                              tooltip: t('تحريك لأسفل', 'Move down'),
                              onPressed: i == rows.length - 1 ? null : () => move(i, i + 2),
                              icon: const Icon(Icons.arrow_downward_rounded, size: 19)),
                          ]),
                        );
                      },
                    ),
                  ),
                ),
                const Divider(),
                Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    TextButton.icon(onPressed: saving ? null : restore,
                        icon: const Icon(Icons.restore),
                        label: Text(t('الترتيب الأصلي', 'Reset order'))),
                    FilledButton.icon(onPressed: saving ? null : () => Navigator.pop(context),
                        icon: Icon(saving ? Icons.hourglass_top : Icons.check),
                        label: Text(saving ? t('جارٍ الحفظ', 'Saving') : t('تم', 'Done'))),
                  ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
