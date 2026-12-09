
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cash_register.dart';
import '../bloc/cash_registers_bloc.dart';
import '../bloc/cash_registers_event.dart';
import '../bloc/cash_registers_state.dart';
import '../widgets/cash_register_card.dart';
import '../widgets/cash_register_filters.dart';
import '../widgets/cash_register_form_dialog.dart';

class CashRegistersPage extends StatefulWidget {
  final int storeId;
  final int terminalId;

  const CashRegistersPage({
    super.key,
    required this.storeId,
    required this.terminalId,
  });

  @override
  State<CashRegistersPage> createState() => _CashRegistersPageState();
}

class _CashRegistersPageState extends State<CashRegistersPage> {
  final TextEditingController _searchController =
      TextEditingController();

  bool _activeOnly = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CashRegistersBloc>().add(
            CashRegistersEvent.watch(
              storeId: widget.storeId,
              terminalId: widget.terminalId,
            ),
          );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CashRegister> _filterRegisters(
    List<CashRegister> registers,
  ) {
    return registers.where((register) {
      final query = _searchQuery.trim().toLowerCase();

      final matchesSearch = query.isEmpty ||
          register.name.toLowerCase().contains(query) ||
          register.registerCode.toLowerCase().contains(query) ||
          (register.drawerCode ?? '').toLowerCase().contains(query);

      final matchesActive =
          !_activeOnly || register.isActive;

      return matchesSearch && matchesActive;
    }).toList();
  }

  void _showForm({CashRegister? register}) {
    final bloc = context.read<CashRegistersBloc>();
    showDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: CashRegisterFormDialog(
          storeId: widget.storeId,
          terminalId: widget.terminalId,
          register: register,
        ),
      ),
    );
  }

  void _deleteRegister(CashRegister register) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف صندوق الكاشير'),
        content: Text(
          'هل أنت متأكد من حذف الصندوق "${register.name}"؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              Navigator.pop(dialogContext);

              context.read<CashRegistersBloc>().add(
                    CashRegistersEvent.delete(
                      id: register.id!,
                    ),
                  );
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _setDefault(CashRegister register) {
    context.read<CashRegistersBloc>().add(
          CashRegistersEvent.setDefault(
            terminalId: widget.terminalId,
            registerId: register.id!,
          ),
        );
  }

  void _toggleActive(CashRegister register) {
    context.read<CashRegistersBloc>().add(
          CashRegistersEvent.setActive(
            id: register.id!,
            isActive: !register.isActive,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CashRegistersBloc, CashRegistersState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red.shade700,
            ),
          );
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: Colors.green.shade700,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('صناديق الكاشير'),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<CashRegistersBloc>().add(
                      CashRegistersEvent.load(
                        storeId: widget.storeId,
                        terminalId: widget.terminalId,
                        activeOnly: _activeOnly,
                      ),
                    );
              },
              icon: const Icon(Icons.refresh),
            ),
            const SizedBox(width: 8),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'cash-registers-add',
          onPressed: () => _showForm(),
          icon: const Icon(Icons.add),
          label: const Text('إضافة صندوق'),
        ),
        body: BlocBuilder<CashRegistersBloc, CashRegistersState>(
          builder: (context, state) {
            final registers = _filterRegisters(state.registers);

            final totalCount = state.registers.length;
            final activeCount = state.registers
                .where((e) => e.isActive)
                .length;
            final defaultCount = state.registers
                .where((e) => e.isDefault)
                .length;

            return Column(
              children: [
                _buildSummary(
                  totalCount: totalCount,
                  activeCount: activeCount,
                  defaultCount: defaultCount,
                ),
                CashRegisterFilters(
                  searchController: _searchController,
                  searchQuery: _searchQuery,
                  activeOnly: _activeOnly,
                  onSearchChanged: (value) {
                    setState(() => _searchQuery = value);
                  },
                  onActiveOnlyChanged: (value) {
                    setState(() => _activeOnly = value);
                    context.read<CashRegistersBloc>().add(
                          CashRegistersEvent.watch(
                            storeId: widget.storeId,
                            terminalId: widget.terminalId,
                            activeOnly: value,
                          ),
                        );
                  },
                ),
                Expanded(
                  child: _buildContent(
                    state: state,
                    registers: registers,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSummary({
    required int totalCount,
    required int activeCount,
    required int defaultCount,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 600;

          final items = [
            _SummaryItem(
              title: 'إجمالي الصناديق',
              value: totalCount,
              icon: Icons.point_of_sale,
              color: const Color(0xFF087F5B),
            ),
            _SummaryItem(
              title: 'الصناديق النشطة',
              value: activeCount,
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
            _SummaryItem(
              title: 'الصناديق الافتراضية',
              value: defaultCount,
              icon: Icons.star_outline,
              color: const Color(0xFFD6A84F),
            ),
          ];

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: compact ? 1 : 3,
              mainAxisExtent: 82,
              crossAxisSpacing: 12,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              return _SummaryCard(item: items[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildContent({
    required CashRegistersState state,
    required List<CashRegister> registers,
  }) {
    if (state.isLoading && state.registers.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.errorMessage != null && state.registers.isEmpty) {
      return _EmptyState(
        icon: Icons.error_outline,
        title: 'تعذر تحميل صناديق الكاشير',
        subtitle: state.errorMessage!,
        actionText: 'إعادة المحاولة',
        onAction: () {
          context.read<CashRegistersBloc>().add(
                CashRegistersEvent.watch(
                  storeId: widget.storeId,
                  terminalId: widget.terminalId,
                  activeOnly: _activeOnly,
                ),
              );
        },
      );
    }

    if (registers.isEmpty) {
      return _EmptyState(
        icon: Icons.point_of_sale_outlined,
        title: _searchQuery.isNotEmpty || _activeOnly
            ? 'لا توجد نتائج'
            : 'لا توجد صناديق كاشير',
        subtitle: _searchQuery.isNotEmpty
            ? 'جرب البحث باستخدام اسم أو رمز آخر.'
            : 'ابدأ بإضافة صندوق كاشير جديد لهذا الجهاز.',
        actionText: _searchQuery.isNotEmpty || _activeOnly
            ? 'مسح التصفية'
            : 'إضافة صندوق',
        onAction: () {
          if (_searchQuery.isNotEmpty || _activeOnly) {
            _searchController.clear();
            setState(() {
              _searchQuery = '';
              _activeOnly = false;
            });

            context.read<CashRegistersBloc>().add(
                  CashRegistersEvent.watch(
                    storeId: widget.storeId,
                    terminalId: widget.terminalId,
                  ),
                );
          } else {
            _showForm();
          }
        },
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<CashRegistersBloc>().add(
              CashRegistersEvent.load(
                storeId: widget.storeId,
                terminalId: widget.terminalId,
                activeOnly: _activeOnly,
              ),
            );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 1200
              ? 3
              : constraints.maxWidth >= 750
                  ? 2
                  : 1;

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: registers.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisExtent: 225,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final register = registers[index];

              return  CashRegisterCard(
                register: register,
                onEdit: () => _showForm(register: register),
                onDelete: () => _deleteRegister(register),
                onSetDefault: () => _setDefault(register),
                onToggleActive: () => _toggleActive(register),
              );
            },
          );
        },
      ),
    );
  }
}

// ------------------------------------------------------------
// Summary
// ------------------------------------------------------------

class _SummaryItem {
  final String title;
  final int value;
  final IconData icon;
  final Color color;

  const _SummaryItem({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _SummaryCard extends StatelessWidget {
  final _SummaryItem item;

  const _SummaryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: item.color.withValues(alpha: 0.12),
              child: Icon(item.icon, color: item.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.value.toString(),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Register Card
// ------------------------------------------------------------

// ------------------------------------------------------------
// Empty State
// ------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionText;
  final VoidCallback onAction;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onAction,
              icon: const Icon(Icons.refresh),
              label: Text(actionText),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Register Form Dialog
// ------------------------------------------------------------
