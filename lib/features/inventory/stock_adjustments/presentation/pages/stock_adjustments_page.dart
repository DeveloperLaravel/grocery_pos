import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../app/di/injection.dart';
import '../../domain/entities/stock_adjustment.dart';
import '../bloc/stock_adjustments_bloc.dart';
import '../bloc/stock_adjustments_event.dart';
import '../bloc/stock_adjustments_state.dart';

class StockAdjustmentsPage extends StatelessWidget {
  const StockAdjustmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<StockAdjustmentsBloc>()
        ..add(const StockAdjustmentsEvent.watchAll()),
      child: const _StockAdjustmentsView(),
    );
  }
}

class _StockAdjustmentsView extends StatefulWidget {
  const _StockAdjustmentsView();

  @override
  State<_StockAdjustmentsView> createState() => _StockAdjustmentsViewState();
}

class _StockAdjustmentsViewState extends State<_StockAdjustmentsView> {
  final _searchController = TextEditingController();
  String _status = 'all';
  String _search = '';

  static const _statuses = [
    'all',
    'draft',
    'approved',
    'applied',
    'cancelled',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'draft':
        return 'مسودة';
      case 'approved':
        return 'معتمدة';
      case 'applied':
        return 'مطبقة';
      case 'cancelled':
        return 'ملغاة';
      default:
        return 'الكل';
    }
  }

  Color _statusColor(String status, ColorScheme colors) {
    switch (status) {
      case 'draft':
        return colors.onSurfaceVariant;
      case 'approved':
        return colors.primary;
      case 'applied':
        return Colors.green;
      case 'cancelled':
        return colors.error;
      default:
        return colors.onSurfaceVariant;
    }
  }

  List<StockAdjustment> _filtered(List<StockAdjustment> adjustments) {
    return adjustments.where((adjustment) {
      final matchesSearch = adjustment.adjustmentNumber
          .toLowerCase()
          .contains(_search.toLowerCase());
      final matchesStatus = _status == 'all' || adjustment.status == _status;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<StockAdjustmentsBloc, StockAdjustmentsState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;
        if (message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(message)));
          if (state.successMessage != null) {
            context
                .read<StockAdjustmentsBloc>()
                .add(const StockAdjustmentsEvent.clearMessages());
          }
        }
      },
      builder: (context, state) {
        final adjustments = _filtered(state.adjustments);

        return Scaffold(
          appBar: AppBar(
            title: const Text('التسويات المخزنية'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () => context
                    .read<StockAdjustmentsBloc>()
                    .add(const StockAdjustmentsEvent.watchAll()),
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        labelText: 'ابحث برقم التسوية',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) =>
                          setState(() => _search = value.trim()),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _status,
                      decoration: const InputDecoration(
                        labelText: 'الحالة',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: _statuses
                          .map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Text(_statusLabel(status)),
                            ),
                          )
                          .toList(),
                      onChanged: (status) {
                        if (status != null) {
                          setState(() => _status = status);
                        }
                      },
                    ),
                  ],
                ),
              ),
              if (state.isLoading && state.adjustments.isEmpty)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.errorMessage != null && state.adjustments.isEmpty)
                Expanded(
                  child: _MessageView(
                    message: state.errorMessage!,
                    actionLabel: 'إعادة المحاولة',
                    onAction: () => context
                        .read<StockAdjustmentsBloc>()
                        .add(const StockAdjustmentsEvent.watchAll()),
                  ),
                )
              else if (adjustments.isEmpty)
                const Expanded(
                  child: _MessageView(message: 'لا توجد تسويات مخزنية'),
                )
              else
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context
                          .read<StockAdjustmentsBloc>()
                          .add(const StockAdjustmentsEvent.watchAll());
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: adjustments.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final adjustment = adjustments[index];
                        return Card(
                          child: ListTile(
                            onTap: () => _showDetails(context, adjustment),
                            title: Text(
                              adjustment.adjustmentNumber,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                '${adjustment.adjustmentType == 'increase' ? 'زيادة' : 'نقص'}'
                                ' · المخزن ${adjustment.storeId}'
                                ' · ${DateFormat.yMd().format(adjustment.adjustmentDate)}',
                              ),
                            ),
                            leading: CircleAvatar(
                              backgroundColor: _statusColor(
                                adjustment.status,
                                colors,
                              ).withValues(alpha: 0.12),
                              child: Icon(
                                adjustment.adjustmentType == 'increase'
                                    ? Icons.add_rounded
                                    : Icons.remove_rounded,
                                color: _statusColor(
                                  adjustment.status,
                                  colors,
                                ),
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Chip(
                                  label: Text(_statusLabel(adjustment.status)),
                                  visualDensity: VisualDensity.compact,
                                  labelStyle: TextStyle(
                                    color: _statusColor(
                                      adjustment.status,
                                      colors,
                                    ),
                                  ),
                                ),
                                _actionMenu(context, adjustment, state),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _actionMenu(
    BuildContext context,
    StockAdjustment adjustment,
    StockAdjustmentsState state,
  ) {
    final actions = <PopupMenuEntry<String>>[];
    if (adjustment.status == 'draft') {
      actions.add(
        const PopupMenuItem(value: 'approve', child: Text('اعتماد')),
      );
    }
    if (adjustment.status == 'approved') {
      actions.add(
        const PopupMenuItem(value: 'apply', child: Text('تطبيق')),
      );
    }
    if (adjustment.status == 'draft' || adjustment.status == 'approved') {
      actions.add(
        const PopupMenuItem(value: 'cancel', child: Text('إلغاء')),
      );
    }
    if (actions.isEmpty) return const SizedBox(width: 8);

    return PopupMenuButton<String>(
      enabled: !state.isProcessing,
      onSelected: (action) => _confirmAction(
        context,
        adjustment,
        action,
      ),
      itemBuilder: (_) => actions,
    );
  }

  Future<void> _confirmAction(
    BuildContext context,
    StockAdjustment adjustment,
    String action,
  ) async {
    final label = switch (action) {
      'approve' => 'اعتماد',
      'apply' => 'تطبيق',
      _ => 'إلغاء',
    };
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$label التسوية'),
        content: Text('هل تريد $label التسوية ${adjustment.adjustmentNumber}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('رجوع'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(label),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final bloc = context.read<StockAdjustmentsBloc>();
    if (action == 'approve') {
      bloc.add(StockAdjustmentsEvent.approve(id: adjustment.id));
    } else if (action == 'apply') {
      bloc.add(StockAdjustmentsEvent.apply(id: adjustment.id));
    } else if (action == 'cancel') {
      bloc.add(StockAdjustmentsEvent.cancel(adjustment.id));
    }
  }

  void _showDetails(BuildContext context, StockAdjustment adjustment) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(adjustment.adjustmentNumber),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('الحالة: ${_statusLabel(adjustment.status)}'),
            Text(
                'النوع: ${adjustment.adjustmentType == 'increase' ? 'زيادة' : 'نقص'}'),
            Text('المخزن: ${adjustment.storeId}'),
            Text('السبب: ${adjustment.reasonType}'),
            Text(
                'التاريخ: ${DateFormat.yMd().format(adjustment.adjustmentDate)}'),
            if (adjustment.note?.isNotEmpty == true)
              Text('ملاحظات: ${adjustment.note}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
