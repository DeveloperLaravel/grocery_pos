
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_count.dart';
import '../bloc/stock_counts_bloc.dart';
import '../bloc/stock_counts_event.dart';
import '../bloc/stock_counts_state.dart';


class StockCountsPage extends StatelessWidget {
  const StockCountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<StockCountsBloc>()
        ..add(const StockCountsEvent.loadAll()),
      child: const _StockCountsView(),
    );
  }
}

class _StockCountsView extends StatefulWidget {
  const _StockCountsView();

  @override
  State<_StockCountsView> createState() => _StockCountsViewState();
}

class _StockCountsViewState extends State<_StockCountsView> {
  final TextEditingController _searchController =
      TextEditingController();

  StockCountStatus? _selectedStatus;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<StockCount> _filterCounts(List<StockCount> counts) {
    var result = counts;

    if (_selectedStatus != null) {
      result = result
          .where((e) => e.status == _selectedStatus)
          .toList();
    }

    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result
          .where((e) =>
              e.countNumber.toLowerCase().contains(query))
          .toList();
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الجرد المخزني'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<StockCountsBloc>().add(
                    const StockCountsEvent.loadAll(),
                  );
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'stock-counts-add',
        onPressed: () => _showCreateDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('جرد جديد'),
      ),
      body: BlocBuilder<StockCountsBloc, StockCountsState>(
        builder: (context, state) {
          // يعتمد هذا الجزء على حقول الحالة الموضحة
          // في نهاية الإجابة.
          if (state.isLoading && state.counts.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.errorMessage != null &&
              state.counts.isEmpty) {
            return _ErrorView(
              message: state.errorMessage!,
              onRetry: () {
                context.read<StockCountsBloc>().add(
                      const StockCountsEvent.loadAll(),
                    );
              },
            );
          }

          final counts = _filterCounts(state.counts);

          return RefreshIndicator(
            onRefresh: () async {
              context.read<StockCountsBloc>().add(
                    const StockCountsEvent.loadAll(),
                  );
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              children: [
                _buildHeader(context),
                const SizedBox(height: 20),

                _buildStatistics(context, state.counts),

                const SizedBox(height: 24),

                _buildSearch(context),

                const SizedBox(height: 12),

                _buildFilters(context),

                const SizedBox(height: 20),

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'عمليات الجرد',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      '${counts.length} عملية',
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (counts.isEmpty)
                  _EmptyView(
                    searching:
                        _searchController.text.isNotEmpty ||
                        _selectedStatus != null,
                    onAdd: () => _showCreateDialog(context),
                  )
                else
                  ...counts.map(
                    (count) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _CountCard(
                        count: count,
                        onTap: () => _showCountDetails(
                          context,
                          count,
                        ),
                        onAction: (action) =>
                            _handleAction(context, count, action),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.primary,
            colors.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إدارة الجرد المخزني',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تابع الكميات الفعلية وقارنها بأرصدة النظام',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Icon(
              Icons.fact_check_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics(
    BuildContext context,
    List<StockCount> counts,
  ) {
    final total = counts.length;
    final draft = counts.where((e) => e.isDraft).length;
    final progress =
        counts.where((e) => e.isInProgress).length;
    final completed = counts
        .where((e) =>
            e.isCompleted || e.isApproved || e.isApplied)
        .length;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: [
        _StatCard(
          title: 'إجمالي العمليات',
          value: total.toString(),
          icon: Icons.inventory_rounded,
          color: const Color(0xFF087F5B),
        ),
        _StatCard(
          title: 'المسودات',
          value: draft.toString(),
          icon: Icons.edit_note_rounded,
          color: const Color(0xFFE5A43B),
        ),
        _StatCard(
          title: 'قيد التنفيذ',
          value: progress.toString(),
          icon: Icons.pending_actions_rounded,
          color: const Color(0xFF4285D4),
        ),
        _StatCard(
          title: 'مكتملة أو معتمدة',
          value: completed.toString(),
          icon: Icons.check_circle_outline_rounded,
          color: const Color(0xFF159B68),
        ),
      ],
    );
  }

  Widget _buildSearch(BuildContext context) {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'ابحث برقم عملية الجرد...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _searchController.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.close_rounded),
              ),
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    final statuses = <StockCountStatus?>[
      null,
      ...StockCountStatus.values,
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: statuses.map((status) {
          final selected = _selectedStatus == status;

          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(
                status == null
                    ? 'الكل'
                    : _statusName(status),
              ),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  _selectedStatus = status;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _showCreateDialog(BuildContext context) async {
    final numberController = TextEditingController(
      text: 'CNT-${DateTime.now().millisecondsSinceEpoch}',
    );

    final storeController = TextEditingController();

    DateTime countDate = DateTime.now();
    bool blindCount = false;
    bool freezeStock = false;

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('إنشاء عملية جرد'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: numberController,
                      decoration: const InputDecoration(
                        labelText: 'رقم الجرد',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: storeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رقم المخزن',
                        prefixIcon: Icon(Icons.warehouse_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_month),
                      title: const Text('تاريخ الجرد'),
                      subtitle: Text(
                        DateFormat('yyyy/MM/dd').format(countDate),
                      ),
                      onTap: () async {
                        final selected = await showDatePicker(
                          context: context,
                          initialDate: countDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );

                        if (selected != null) {
                          setDialogState(() {
                            countDate = selected;
                          });
                        }
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('الجرد الأعمى'),
                      subtitle: const Text(
                        'إخفاء رصيد النظام أثناء العد',
                      ),
                      value: blindCount,
                      onChanged: (value) {
                        setDialogState(() {
                          blindCount = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('تجميد المخزون'),
                      subtitle: const Text(
                        'منع حركات المخزون أثناء الجرد',
                      ),
                      value: freezeStock,
                      onChanged: (value) {
                        setDialogState(() {
                          freezeStock = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext, false),
                  child: const Text('إلغاء'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    final storeId =
                        int.tryParse(storeController.text.trim());

                    if (numberController.text.trim().isEmpty ||
                        storeId == null ||
                        storeId <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'أدخل رقم الجرد ورقم مخزن صحيح',
                          ),
                        ),
                      );
                      return;
                    }

                    Navigator.pop(dialogContext, true);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إنشاء'),
                ),
              ],
            );
          },
        );
      },
    );

    if (!mounted) return;

    if (result == true) {
      // ignore: use_build_context_synchronously
      context.read<StockCountsBloc>().add(
            StockCountsEvent.create(
              countNumber: numberController.text.trim(),
              storeId: int.parse(storeController.text.trim()),
              countDate: countDate,
              isBlindCount: blindCount,
              freezeStock: freezeStock,
            ),
          );
    }

    numberController.dispose();
    storeController.dispose();
  }

  void _showCountDetails(
    BuildContext context,
    StockCount count,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count.countNumber,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _DetailRow(
                  label: 'المخزن',
                  value: count.storeId.toString(),
                ),
                _DetailRow(
                  label: 'التاريخ',
                  value: DateFormat('yyyy/MM/dd')
                      .format(count.countDate),
                ),
                _DetailRow(
                  label: 'الحالة',
                  value: _statusName(count.status),
                ),
                _DetailRow(
                  label: 'عدد الأصناف',
                  value: count.totalItems.toString(),
                ),
                _DetailRow(
                  label: 'تم عدها',
                  value: count.countedItems.toString(),
                ),
                _DetailRow(
                  label: 'المتبقي',
                  value: count.pendingItems.toString(),
                ),
                _DetailRow(
                  label: 'الفائض',
                  value: count.surplusItems.toString(),
                ),
                _DetailRow(
                  label: 'العجز',
                  value: count.shortageItems.toString(),
                ),
                const SizedBox(height: 12),
                if (count.note?.isNotEmpty == true)
                  Text('ملاحظات: ${count.note}'),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleAction(
    BuildContext context,
    StockCount count,
    String action,
  ) async {
    final bloc = context.read<StockCountsBloc>();

    switch (action) {
      case 'start':
        final name = await _askUser(context, 'اسم القائم بالجرد');
        if (name == null || !context.mounted) return;
        bloc.add(StockCountsEvent.start(
          countId: count.id,
          countedBy: name,
        ));
        break;

      case 'complete':
        final confirmed = await _confirm(
          context,
          'إكمال الجرد',
          'هل تريد إنهاء عملية الجرد؟',
        );
        if (confirmed && context.mounted) {
          bloc.add(StockCountsEvent.complete(count.id));
        }
        break;

      case 'approve':
        final name = await _askUser(context, 'اسم المعتمد');
        if (name == null || !context.mounted) return;
        bloc.add(StockCountsEvent.approve(
          countId: count.id,
          approvedBy: name,
        ));
        break;

      case 'apply':
        final confirmed = await _confirm(
          context,
          'تطبيق الجرد',
          'سيتم تحديث أرصدة المخزون بناءً على نتائج الجرد. هل تريد المتابعة؟',
        );
        if (confirmed && context.mounted) {
          final name = await _askUser(context, 'اسم منفذ التطبيق');
          if (name == null || !context.mounted) return;
          bloc.add(StockCountsEvent.apply(
            countId: count.id,
            appliedBy: name,
          ));
        }
        break;

      case 'cancel':
        final confirmed = await _confirm(
          context,
          'إلغاء الجرد',
          'هل أنت متأكد من إلغاء عملية الجرد؟',
        );
        if (confirmed && context.mounted) {
          bloc.add(StockCountsEvent.cancel(count.id));
        }
        break;

      case 'delete':
        final confirmed = await _confirm(
          context,
          'حذف الجرد',
          'سيتم حذف عملية الجرد. هل تريد المتابعة؟',
        );
        if (confirmed && context.mounted) {
          bloc.add(StockCountsEvent.delete(count.id));
        }
        break;
    }
  }

  Future<String?> _askUser(
    BuildContext context,
    String title,
  ) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'أدخل الاسم',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                Navigator.pop(dialogContext, value);
              }
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );

    controller.dispose();
    return result;
  }

  Future<bool> _confirm(
    BuildContext context,
    String title,
    String message,
  ) async {
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, false),
                child: const Text('رجوع'),
              ),
              FilledButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, true),
                child: const Text('تأكيد'),
              ),
            ],
          ),
        ) ??
        false;
  }
}

String _statusName(StockCountStatus status) {
  switch (status) {
    case StockCountStatus.draft:
      return 'مسودة';
    case StockCountStatus.inProgress:
      return 'قيد التنفيذ';
    case StockCountStatus.completed:
      return 'مكتمل';
    case StockCountStatus.approved:
      return 'معتمد';
    case StockCountStatus.applied:
      return 'تم التطبيق';
    case StockCountStatus.cancelled:
      return 'ملغي';
  }
}

class _CountCard extends StatelessWidget {
  final StockCount count;
  final VoidCallback onTap;
  final ValueChanged<String> onAction;

  const _CountCard({
    required this.count,
    required this.onTap,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final color = _statusColor(count.status);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      Icons.fact_check_outlined,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          count.countNumber,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'المخزن رقم ${count.storeId}',
                          style: TextStyle(
                            color: colors.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _StatusBadge(
                    label: _statusName(count.status),
                    color: color,
                  ),
                  PopupMenuButton<String>(
                    onSelected: onAction,
                    itemBuilder: (_) => _menuItems(count),
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                children: [
                  _InfoItem(
                    icon: Icons.calendar_today_outlined,
                    text: DateFormat('yyyy/MM/dd')
                        .format(count.countDate),
                  ),
                  const Spacer(),
                  _InfoItem(
                    icon: Icons.inventory_2_outlined,
                    text: '${count.totalItems} أصناف',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _ProgressPart(
                    label: 'تم العد',
                    value: count.countedItems,
                    total: count.totalItems,
                    color: const Color(0xFF159B68),
                  ),
                  const SizedBox(width: 12),
                  _ProgressPart(
                    label: 'متبقي',
                    value: count.pendingItems,
                    total: count.totalItems,
                    color: const Color(0xFFE5A43B),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (count.isBlindCount)
                    const _SmallTag(
                      icon: Icons.visibility_off_outlined,
                      label: 'جرد أعمى',
                    ),
                  if (count.freezeStock) ...[
                    const SizedBox(width: 6),
                    const _SmallTag(
                      icon: Icons.lock_outline,
                      label: 'تجميد المخزون',
                    ),
                  ],
                  const Spacer(),
                  Text(
                    'عرض التفاصيل',
                    style: TextStyle(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: colors.primary,
                    size: 19,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<PopupMenuEntry<String>> _menuItems(StockCount count) {
    final actions = <PopupMenuEntry<String>>[];

    if (count.isDraft) {
      actions.add(
        const PopupMenuItem(
          value: 'start',
          child: Text('بدء الجرد'),
        ),
      );
      actions.add(
        const PopupMenuItem(
          value: 'delete',
          child: Text('حذف'),
        ),
      );
    }

    if (count.isInProgress) {
      actions.add(
        const PopupMenuItem(
          value: 'complete',
          child: Text('إكمال الجرد'),
        ),
      );
      actions.add(
        const PopupMenuItem(
          value: 'cancel',
          child: Text('إلغاء الجرد'),
        ),
      );
    }

    if (count.isCompleted) {
      actions.add(
        const PopupMenuItem(
          value: 'approve',
          child: Text('اعتماد الجرد'),
        ),
      );
      actions.add(
        const PopupMenuItem(
          value: 'cancel',
          child: Text('إلغاء الجرد'),
        ),
      );
    }

    if (count.isApproved) {
      actions.add(
        const PopupMenuItem(
          value: 'apply',
          child: Text('تطبيق على المخزون'),
        ),
      );
    }

    return actions;
  }
}

Color _statusColor(StockCountStatus status) {
  switch (status) {
    case StockCountStatus.draft:
      return const Color(0xFFE5A43B);
    case StockCountStatus.inProgress:
      return const Color(0xFF4285D4);
    case StockCountStatus.completed:
      return const Color(0xFF159B68);
    case StockCountStatus.approved:
      return const Color(0xFF087F5B);
    case StockCountStatus.applied:
      return const Color(0xFF2B8C83);
    case StockCountStatus.cancelled:
      return const Color(0xFFD94F55);
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 15,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

class _ProgressPart extends StatelessWidget {
  final String label;
  final int value;
  final int total;
  final Color color;

  const _ProgressPart({
    required this.label,
    required this.value,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : value / total;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 10),
              ),
              Text(
                '$value / $total',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: color.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallTag extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SmallTag({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final bool searching;
  final VoidCallback onAdd;

  const _EmptyView({
    required this.searching,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Column(
        children: [
          Icon(
            searching
                ? Icons.search_off_rounded
                : Icons.fact_check_outlined,
            size: 65,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 14),
          Text(
            searching
                ? 'لا توجد نتائج مطابقة'
                : 'لا توجد عمليات جرد',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            searching
                ? 'جرّب تغيير البحث أو التصفية'
                : 'ابدأ بإنشاء عملية الجرد الأولى',
          ),
          if (!searching) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('إنشاء جرد'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}
