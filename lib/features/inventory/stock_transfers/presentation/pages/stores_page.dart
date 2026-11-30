import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/stock_transfer.dart';
import '../../../../../app/router/app_navigation.dart';
import '../bloc/stores_bloc.dart';
import '../bloc/stores_event.dart';
import '../bloc/stores_state.dart';
import 'store_details_dialog.dart';
import 'stores_form_dialog.dart';

class StoresPage extends StatefulWidget {
  const StoresPage({super.key});

  @override
  State<StoresPage> createState() => _StoresPageState();
}

class _StoresPageState extends State<StoresPage> {
  final TextEditingController _searchController = TextEditingController();

  bool _activeOnly = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;

      final bloc = context.read<StoresBloc>();

      bloc.add(const StoresEvent.watchAll());
      bloc.add(const StoresEvent.count());
      bloc.add(const StoresEvent.countActive());
      bloc.add(const StoresEvent.getMain());
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    setState(() {});
  }

  List<Store> _filterStores(StoresState state) {
    final source = _activeOnly ? state.activeStores : state.stores;

    final query = _searchController.text.trim().toLowerCase();

    if (query.isEmpty) return source;

    return source.where((store) {
      return store.name.toLowerCase().contains(query) ||
          (store.storeCode ?? '').toLowerCase().contains(query) ||
          (store.city ?? '').toLowerCase().contains(query) ||
          (store.phone ?? '').contains(query);
    }).toList();
  }

  void _openCreateDialog() {
    final bloc = context.read<StoresBloc>();
    showDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const StoresFormDialog(),
      ),
    );
  }

  void _openEditDialog(Store store) {
    final bloc = context.read<StoresBloc>();
    showDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: StoresFormDialog(store: store),
      ),
    );
  }

  void _showDetails(Store store) {
    showDialog<void>(
      context: context,
      builder: (_) => StoreDetailsDialog(
        store: store,
        onEdit: () => _openEditDialog(store),
      ),
    );
  }

  void _openProductStocks(Store store) {
    final storeId = store.id;
    if (storeId == null || storeId <= 0) return;

    AppNavigation.productStocks(
      context,
      storeId,
      storeName: store.name,
    );
  }

  void _setMain(Store store) {
    if (store.id == null || store.isMain) return;

    context.read<StoresBloc>().add(
          StoresEvent.setMain(id: store.id!),
        );
  }

  void _toggleStatus(Store store) {
    if (store.id == null) return;

    final bloc = context.read<StoresBloc>();

    if (store.isActive) {
      bloc.add(
        StoresEvent.deactivate(id: store.id!),
      );
    } else {
      bloc.add(
        StoresEvent.activate(id: store.id!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocListener<StoresBloc, StoresState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        final message = state.successMessage ?? state.errorMessage;

        if (message != null && message.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor:
                    state.errorMessage != null ? colors.error : colors.primary,
              ),
            );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<StoresBloc, StoresState>(
            builder: (context, state) {
              final stores = _filterStores(state);

              return RefreshIndicator(
                onRefresh: () async {
                  final bloc = context.read<StoresBloc>();
                  final refreshed = bloc.stream.firstWhere(
                    (state) => state.status != StoresStatus.loading,
                  );
                  bloc.add(const StoresEvent.watchAll());
                  await refreshed;
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.all(20),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildHeader(context),
                          const SizedBox(height: 22),
                          _buildStatistics(state),
                          const SizedBox(height: 22),
                          _buildSearchAndFilters(),
                          const SizedBox(height: 18),
                          _buildSectionHeader(context, stores.length),
                          const SizedBox(height: 12),
                          if (state.status == StoresStatus.loading &&
                              state.stores.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(50),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else if (state.hasError && state.stores.isEmpty)
                            _buildError(state)
                          else if (stores.isEmpty)
                            _buildEmpty(context)
                          else
                            ...stores.map(
                              (store) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _buildStoreCard(context, store),
                              ),
                            ),
                          const SizedBox(height: 30),
                        ]),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 500;

        final title = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إدارة المخازن',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'إدارة وتنظيم مخازن المتجر',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        );

        final addButton = FilledButton.icon(
          onPressed: _openCreateDialog,
          icon: const Icon(Icons.add_rounded),
          label: const Text('إضافة مخزن'),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: addButton,
              ),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: title),
            addButton,
          ],
        );
      },
    );
  }

  Widget _buildStatistics(StoresState state) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final count = width < 500 ? 2 : 3;

        final cards = [
          _StatisticCard(
            title: 'إجمالي المخازن',
            value: state.totalCount,
            icon: Icons.warehouse_outlined,
            color: Colors.blue,
          ),
          _StatisticCard(
            title: 'المخازن النشطة',
            value: state.activeCount,
            icon: Icons.check_circle_outline,
            color: Colors.green,
          ),
          _StatisticCard(
            title: 'المخازن غير النشطة',
            value: state.totalCount - state.activeCount,
            icon: Icons.pause_circle_outline,
            color: Colors.orange,
          ),
        ];

        return GridView.count(
          crossAxisCount: count,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: width < 500 ? 1.65 : 2.2,
          children: cards,
        );
      },
    );
  }

  Widget _buildSearchAndFilters() {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        TextField(
          controller: _searchController,
          onChanged: _search,
          decoration: InputDecoration(
            hintText: 'ابحث باسم المخزن أو الكود أو المدينة...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.close),
                  )
                : null,
            filled: true,
            fillColor: colors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('جميع المخازن'),
                selected: !_activeOnly,
                onSelected: (_) {
                  setState(() => _activeOnly = false);
                },
              ),
              ChoiceChip(
                label: const Text('النشطة فقط'),
                selected: _activeOnly,
                onSelected: (_) {
                  setState(() => _activeOnly = true);
                  context.read<StoresBloc>().add(
                        const StoresEvent.loadActive(),
                      );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    int count,
  ) {
    return Row(
      children: [
        const Icon(Icons.warehouse_outlined),
        const SizedBox(width: 8),
        const Text(
          'قائمة المخازن',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        Text(
          '$count مخزن',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildStoreCard(BuildContext context, Store store) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.warehouse_rounded,
                    color: colors.primary,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'الكود: ${store.storeCode ?? '-'}',
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (store.isMain)
                  const _StoreBadge(
                    text: 'رئيسي',
                    color: Colors.amber,
                    icon: Icons.star_rounded,
                  ),
              ],
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _InfoItem(
                  icon: Icons.location_on_outlined,
                  text: store.city ?? 'غير محدد',
                ),
                _InfoItem(
                  icon: Icons.phone_outlined,
                  text: store.phone ?? 'لا يوجد هاتف',
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _StoreBadge(
                  text: store.isActive ? 'نشط' : 'غير نشط',
                  color: store.isActive ? Colors.green : Colors.grey,
                  icon: store.isActive
                      ? Icons.check_circle_outline
                      : Icons.pause_circle_outline,
                ),
                const Spacer(),
                PopupMenuButton<String>(
                  tooltip: 'الإجراءات',
                  onSelected: (value) {
                    switch (value) {
                      case 'details':
                        _showDetails(store);
                        break;
                      case 'stocks':
                        _openProductStocks(store);
                        break;
                      case 'edit':
                        _openEditDialog(store);
                        break;
                      case 'main':
                        _setMain(store);
                        break;
                      case 'status':
                        _toggleStatus(store);
                        break;
                    }
                  },
                  itemBuilder: (_) => [
                    if (store.id != null)
                      const PopupMenuItem(
                        value: 'stocks',
                        child: ListTile(
                          leading: Icon(Icons.inventory_2_outlined),
                          title: Text('أرصدة المنتجات'),
                          dense: true,
                        ),
                      ),
                    const PopupMenuItem(
                      value: 'details',
                      child: ListTile(
                        leading: Icon(Icons.visibility_outlined),
                        title: Text('التفاصيل'),
                        dense: true,
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        leading: Icon(Icons.edit_outlined),
                        title: Text('تعديل'),
                        dense: true,
                      ),
                    ),
                    if (!store.isMain && store.isActive)
                      const PopupMenuItem(
                        value: 'main',
                        child: ListTile(
                          leading: Icon(Icons.star_outline),
                          title: Text('تعيين كمخزن رئيسي'),
                          dense: true,
                        ),
                      ),
                    PopupMenuItem(
                      value: 'status',
                      child: ListTile(
                        leading: Icon(
                          store.isActive
                              ? Icons.pause_circle_outline
                              : Icons.play_circle_outline,
                        ),
                        title: Text(
                          store.isActive ? 'تعطيل' : 'تفعيل',
                        ),
                        dense: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.warehouse_outlined,
              size: 65,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            const Text(
              'لا توجد مخازن',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _searchController.text.isNotEmpty
                  ? 'لم يتم العثور على نتائج مطابقة'
                  : 'ابدأ بإضافة أول مخزن للمتجر',
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (_searchController.text.isEmpty) ...[
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _openCreateDialog,
                icon: const Icon(Icons.add),
                label: const Text('إضافة مخزن'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildError(StoresState state) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const Icon(
              Icons.error_outline,
              size: 45,
              color: Colors.red,
            ),
            const SizedBox(height: 12),
            Text(state.errorMessage ?? 'حدث خطأ أثناء تحميل المخازن'),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                context.read<StoresBloc>().add(
                      const StoresEvent.loadAll(),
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

class _StatisticCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final Color color;

  const _StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 23),
            const SizedBox(height: 6),
            Text(
              '$value',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreBadge extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;

  const _StoreBadge({
    required this.text,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
