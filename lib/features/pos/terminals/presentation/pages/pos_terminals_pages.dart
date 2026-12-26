import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/pages/products_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/pos_terminal.dart';
import '../bloc/pos_terminals_bloc.dart';
import '../bloc/pos_terminals_event.dart';
import '../bloc/pos_terminals_state.dart';
import '../widgets/pos_terminal_form_dialog.dart';

part '../widgets/pos_terminal_card.dart';

part '../widgets/pos_terminals_empty_state.dart';

part '../widgets/pos_terminals_header.dart';

class PosTerminalsPage extends StatefulWidget {
  final int? storeId;

  const PosTerminalsPage({super.key, this.storeId});

  @override
  State<PosTerminalsPage> createState() => _PosTerminalsPageState();
}

class _PosTerminalsPageState extends State<PosTerminalsPage> {
  final TextEditingController _searchController = TextEditingController();

  bool? _activeFilter;

  @override
  void initState() {
    super.initState();

    context.read<PosTerminalsBloc>().add(
      PosTerminalsEvent.watch(storeId: widget.storeId),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PosTerminal> _filterTerminals(List<PosTerminal> terminals) {
    var result = terminals;

    if (_activeFilter != null) {
      result = result.where((e) => e.isActive == _activeFilter).toList();
    }

    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((terminal) {
        return terminal.name.toLowerCase().contains(query) ||
            terminal.terminalCode.toLowerCase().contains(query) ||
            (terminal.deviceName ?? '').toLowerCase().contains(query) ||
            (terminal.deviceId ?? '').toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  void _openCreateDialog() {
    _showTerminalForm(storeId: widget.storeId);
  }

  void _openEditDialog(PosTerminal terminal) {
    _showTerminalForm(storeId: terminal.storeId, terminal: terminal);
  }

  void _showTerminalForm({int? storeId, PosTerminal? terminal}) {
    // الحصول على نفس Bloc الموجود في الصفحة
    final terminalsBloc = context.read<PosTerminalsBloc>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return BlocProvider.value(
          value: terminalsBloc,
          child: PosTerminalFormDialog(storeId: storeId, terminal: terminal),
        );
      },
    );
  }

  Future<void> _confirmDelete(PosTerminal terminal) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف نقطة البيع'),
          content: Text(
            'هل أنت متأكد من حذف "${terminal.name}"؟'
            '\nلا يمكن التراجع عن هذه العملية.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      context.read<PosTerminalsBloc>().add(
        PosTerminalsEvent.delete(id: terminal.id),
      );
    }
  }

  void _setActive(PosTerminal terminal, bool value) {
    context.read<PosTerminalsBloc>().add(
      PosTerminalsEvent.setActive(id: terminal.id, isActive: value),
    );
  }

  void _setDefault(PosTerminal terminal) {
    context.read<PosTerminalsBloc>().add(
      PosTerminalsEvent.setDefault(
        storeId: terminal.storeId,
        terminalId: terminal.id,
      ),
    );
  }

  Future<void> _showDetails(PosTerminal terminal) async {
    final editRequested = await AppNavigation.posTerminalDetails(
      context,
      terminalId: terminal.id,
      terminal: terminal,
    );
    if (editRequested == true && mounted) {
      _openEditDialog(terminal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('نقاط البيع'),
        actions: [
          TextButton.icon(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => Dialog.fullscreen(
                child: BlocProvider(
                  create: (_) => getIt<ProductsBloc>(),
                  child: const ProductsPage(pos: true),
                ),
              ),
            ),
            icon: const Icon(Icons.inventory_2_outlined),
            label: const Text('منتجات نقطة البيع'),
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<PosTerminalsBloc>().add(
                PosTerminalsEvent.load(storeId: widget.storeId),
              );

              context.read<PosTerminalsBloc>().add(
                PosTerminalsEvent.watch(storeId: widget.storeId),
              );
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'pos-terminals-add',
        onPressed: _openCreateDialog,
        icon: const Icon(Icons.add_rounded),
        label: const Text('إضافة نقطة بيع'),
      ),
      body: BlocConsumer<PosTerminalsBloc, PosTerminalsState>(
        listenWhen: (previous, current) =>
            previous.successMessage != current.successMessage ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          final message = state.successMessage ?? state.errorMessage;

          if (message == null) return;

          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: state.errorMessage != null
                    ? colors.error
                    : colors.primary,
              ),
            );

          context.read<PosTerminalsBloc>().add(
            const PosTerminalsEvent.clearMessages(),
          );
        },
        builder: (context, state) {
          final terminals = _filterTerminals(state.terminals);

          final total = state.terminals.length;
          final active = state.terminals.where((e) => e.isActive).length;
          final inactive = total - active;
          final defaults = state.terminals.where((e) => e.isDefault).length;

          return LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding = constraints.maxWidth > 1200
                  ? 32.0
                  : 18.0;

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<PosTerminalsBloc>().add(
                    PosTerminalsEvent.load(storeId: widget.storeId),
                  );
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        20,
                        horizontalPadding,
                        120,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _HeaderSection(this)._buildHeader(context),
                          const SizedBox(height: 20),
                          _buildStatistics(
                            context,
                            total: total,
                            active: active,
                            inactive: inactive,
                            defaults: defaults,
                          ),
                          const SizedBox(height: 24),
                          _buildSearch(context),
                          const SizedBox(height: 14),
                          _buildFilters(context),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'قائمة نقاط البيع',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                '${terminals.length} نقطة',
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          if (state.isLoading && state.terminals.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(50),
                              child: Center(child: CircularProgressIndicator()),
                            )
                          else if (state.errorMessage != null &&
                              state.terminals.isEmpty)
                            _buildError(state.errorMessage!)
                          else if (terminals.isEmpty)
                            _EmptyStateSection(this)._buildEmptyState(context)
                          else
                            _buildTerminalGrid(
                              context,
                              terminals,
                              constraints.maxWidth,
                            ),
                        ]),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildStatistics(
    BuildContext context, {
    required int total,
    required int active,
    required int inactive,
    required int defaults,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 850
            ? 4
            : constraints.maxWidth >= 480
            ? 2
            : 2;

        final items = [
          _StatData(
            'إجمالي النقاط',
            total,
            Icons.point_of_sale_rounded,
            Colors.blue,
          ),
          _StatData(
            'النقاط النشطة',
            active,
            Icons.check_circle_outline_rounded,
            Colors.green,
          ),
          _StatData(
            'غير النشطة',
            inactive,
            Icons.pause_circle_outline_rounded,
            Colors.orange,
          ),
          _StatData('الافتراضية', defaults, Icons.star_rounded, Colors.amber),
        ];

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 100,
          ),
          itemBuilder: (context, index) {
            final item = items[index];

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: item.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(item.icon, color: item.color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.value.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSearch(BuildContext context) {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'ابحث بالاسم أو الكود أو الجهاز...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.close_rounded),
              )
            : null,
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _filterChip('الكل', null),
        _filterChip('نشطة', true),
        _filterChip('غير نشطة', false),
      ],
    );
  }

  Widget _filterChip(String label, bool? value) {
    final selected = _activeFilter == value;

    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) {
        setState(() {
          _activeFilter = value;
        });
      },
    );
  }

  Widget _buildTerminalGrid(
    BuildContext context,
    List<PosTerminal> terminals,
    double width,
  ) {
    final columns = width >= 1200
        ? 3
        : width >= 750
        ? 2
        : 1;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: terminals.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        mainAxisExtent: 240,
      ),
      itemBuilder: (context, index) {
        return _TerminalCardSection(
          this,
        )._buildTerminalCard(context, terminals[index]);
      },
    );
  }

  Widget _buildError(String error) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Center(
        child: Column(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 45,
              color: Colors.red,
            ),
            const SizedBox(height: 12),
            Text(error, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                context.read<PosTerminalsBloc>().add(
                  PosTerminalsEvent.watch(storeId: widget.storeId),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatData {
  final String title;
  final int value;
  final IconData icon;
  final Color color;

  const _StatData(this.title, this.value, this.icon, this.color);
}
