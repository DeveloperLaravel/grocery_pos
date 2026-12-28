import '../../../shared/presentation/widgets/pos_surface.dart';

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

  bool? get _activeFilter =>
      context.read<PosTerminalsBloc>().state.activeFilter;
  void _filter(bool? active) => context.read<PosTerminalsBloc>().add(
    PosTerminalsEvent.filter(query: _searchController.text, active: active),
  );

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
          IconButton(
            tooltip: 'منتجات نقطة البيع',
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
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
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
        heroTag: null,
        onPressed: _openCreateDialog,
        icon: const Icon(Icons.add_rounded),
        label: const Text('إضافة نقطة بيع'),
      ),
      body: BlocListener<PosTerminalsBloc, PosTerminalsState>(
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
        child: BlocBuilder<PosTerminalsBloc, PosTerminalsState>(
          builder: (context, state) {
            final terminals = context.read<PosTerminalsBloc>().visible(state);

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
                    key: const PageStorageKey<String>('terminal-list'),
                    primary: false,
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
                            BlocSelector<
                              PosTerminalsBloc,
                              PosTerminalsState,
                              bool?
                            >(
                              selector: (s) => s.activeFilter,
                              builder: (context, _) => _buildFilters(context),
                            ),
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
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else if (state.errorMessage != null &&
                                state.terminals.isEmpty)
                              _buildError(state.errorMessage!)
                            else if (terminals.isEmpty &&
                                state.terminals.isNotEmpty)
                              Center(
                                child: TextButton.icon(
                                  icon: const Icon(
                                    Icons.filter_alt_off_outlined,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    _filter(null);
                                  },
                                  label: const Text(
                                    'لا توجد نتائج · مسح البحث والتصفية',
                                  ),
                                ),
                              )
                            else if (terminals.isEmpty)
                              _EmptyStateSection(this)._buildEmptyState(context)
                            else
                              _buildTerminalGrid(context, terminals),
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
    final c = Theme.of(context).colorScheme;
    return PosMetrics([
      (
        title: 'إجمالي النقاط',
        value: total,
        icon: Icons.point_of_sale_rounded,
        color: c.primary,
      ),
      (
        title: 'نشطة',
        value: active,
        icon: Icons.check_circle_outline,
        color: c.secondary,
      ),
      (
        title: 'غير نشطة',
        value: inactive,
        icon: Icons.pause_circle_outline,
        color: c.error,
      ),
      (
        title: 'الافتراضية',
        value: defaults,
        icon: Icons.star_rounded,
        color: c.tertiary,
      ),
    ]);
  }

  Widget _buildSearch(BuildContext context) {
    return TextField(
      controller: _searchController,
      onChanged: (_) => _filter(_activeFilter),
      decoration: InputDecoration(
        hintText: 'ابحث بالاسم أو الكود أو الجهاز...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  _filter(_activeFilter);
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
        _filter(value);
      },
    );
  }

  Widget _buildTerminalGrid(BuildContext context, List<PosTerminal> terminals) {
    return LayoutBuilder(
      builder: (context, box) {
        final textSize = MediaQuery.textScalerOf(context).scale(14);
        final count = (box.maxWidth / (340 * (textSize / 14).clamp(1, 2)))
            .floor()
            .clamp(1, 3)
            .toInt();
        final tileWidth = (box.maxWidth - (count - 1) * 14) / count;
        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (var i = 0; i < terminals.length; i++)
              SizedBox(
                key: ValueKey(terminals[i].id),
                width: tileWidth,
                child: PosEntrance(
                  order: i,
                  child: _TerminalCardSection(this)
                      ._buildTerminalCard(context, terminals[i]),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildError(String error) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 45,
              color: Theme.of(context).colorScheme.error,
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
