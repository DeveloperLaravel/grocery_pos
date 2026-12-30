import 'package:grocery_pos/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_count.dart';
import '../bloc/stock_counts_bloc.dart';
import '../bloc/stock_counts_event.dart';
import '../bloc/stock_counts_state.dart';

import '../../domain/usecases/stock_count_rules.dart';
part '../widgets/stock_count_cards.dart';
part '../widgets/stock_count_form.dart';

class StockCountsPage extends StatelessWidget {
  const StockCountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<StockCountsBloc>()..add(const StockCountsEvent.loadAll()),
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
  final TextEditingController _searchController = TextEditingController();

  StockCountStatus? _selectedStatus;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<StockCount> _filterCounts(List<StockCount> counts) =>
      StockCountRules.filter(counts, _searchController.text, _selectedStatus);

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
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null && state.counts.isEmpty) {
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
                        onTap: () => _showCountDetails(context, count),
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
        gradient: LinearGradient(colors: [colors.primary, colors.secondary]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إدارة الجرد المخزني',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تابع الكميات الفعلية وقارنها بأرصدة النظام',
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onPrimary.withValues(alpha: 0.8),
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
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              Icons.fact_check_rounded,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, List<StockCount> counts) {
    final total = counts.length;
    final (draft, progress, completed) = StockCountRules.totals(counts);

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      mainAxisExtent: 108,
      children: [
        _StatCard(
          title: 'إجمالي العمليات',
          value: total.toString(),
          icon: Icons.inventory_rounded,
          color: Theme.of(context).colorScheme.primary,
        ),
        _StatCard(
          title: 'المسودات',
          value: draft.toString(),
          icon: Icons.edit_note_rounded,
          color: AppColors.warning,
        ),
        _StatCard(
          title: 'قيد التنفيذ',
          value: progress.toString(),
          icon: Icons.pending_actions_rounded,
          color: AppColors.info,
        ),
        _StatCard(
          title: 'مكتملة أو معتمدة',
          value: completed.toString(),
          icon: Icons.check_circle_outline_rounded,
          color: AppColors.success,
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
    final statuses = <StockCountStatus?>[null, ...StockCountStatus.values];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: statuses.map((status) {
          final selected = _selectedStatus == status;

          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(status == null ? 'الكل' : _statusName(status)),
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

  void _showCountDetails(BuildContext context, StockCount count) {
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
                _DetailRow(label: 'المخزن', value: count.storeId.toString()),
                _DetailRow(
                  label: 'التاريخ',
                  value: DateFormat('yyyy/MM/dd').format(count.countDate),
                ),
                _DetailRow(label: 'الحالة', value: _statusName(count.status)),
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
        bloc.add(StockCountsEvent.start(countId: count.id, countedBy: name));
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
        bloc.add(StockCountsEvent.approve(countId: count.id, approvedBy: name));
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
          bloc.add(StockCountsEvent.apply(countId: count.id, appliedBy: name));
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

  Future<String?> _askUser(BuildContext context, String title) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'أدخل الاسم'),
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
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('رجوع'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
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
