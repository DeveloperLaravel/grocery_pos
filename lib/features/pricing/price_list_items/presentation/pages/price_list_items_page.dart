import 'package:grocery_pos/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/price_list_item.dart';
import '../bloc/price_list_items_bloc.dart';
import '../bloc/price_list_items_event.dart';
import '../bloc/price_list_items_state.dart';

import '../../domain/usecases/price_list_item_rules.dart';
part '../widgets/price_item_form.dart';

class PriceListItemsPage extends StatefulWidget {
  final int priceListId;
  final String priceListName;

  const PriceListItemsPage({
    super.key,
    required this.priceListId,
    required this.priceListName,
  });

  @override
  State<PriceListItemsPage> createState() => _PriceListItemsPageState();
}

class _PriceListItemsPageState extends State<PriceListItemsPage> {
  Color get primary => Theme.of(context).colorScheme.primary;
  Color get secondary => Theme.of(context).colorScheme.secondary;
  Color get background => Theme.of(context).scaffoldBackgroundColor;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<PriceListItemsBloc>().add(
      PriceListItemsEvent.watchByPriceList(priceListId: widget.priceListId),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PriceListItem> _filterItems(List<PriceListItem> items) =>
      PriceListItemRules.filter(items, _searchController.text);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildSummary(),
                const SizedBox(height: 16),
                _buildSearch(),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocConsumer<PriceListItemsBloc, PriceListItemsState>(
                    listenWhen: (previous, current) =>
                        previous.errorMessage != current.errorMessage ||
                        previous.successMessage != current.successMessage,
                    listener: (context, state) {
                      if (state.errorMessage != null) {
                        _showMessage(state.errorMessage!, isError: true);
                      }

                      if (state.successMessage != null) {
                        _showMessage(state.successMessage!);
                      }

                      if (state.errorMessage != null ||
                          state.successMessage != null) {
                        context.read<PriceListItemsBloc>().add(
                          const PriceListItemsEvent.clearMessages(),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state.status == PriceListItemsStatus.loading &&
                          state.items.isEmpty) {
                        return Center(
                          child: CircularProgressIndicator(color: primary),
                        );
                      }

                      if (state.status == PriceListItemsStatus.failure &&
                          state.items.isEmpty) {
                        return _buildError(state.errorMessage);
                      }

                      final items = _filterItems(state.items);

                      if (items.isEmpty) {
                        return _buildEmpty();
                      }

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth < 650) {
                            return ListView.separated(
                              itemCount: items.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) =>
                                  _buildMobileCard(items[index]),
                            );
                          }

                          return _buildDesktopTable(items);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'price-list-items-add',
          onPressed: () => _showItemDialog(),
          backgroundColor: primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          icon: const Icon(Icons.add),
          label: const Text('إضافة سعر منتج'),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_forward, color: primary),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(Icons.inventory_2_outlined, color: primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أسعار المنتجات',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                widget.priceListName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'تحديث',
          onPressed: () {
            context.read<PriceListItemsBloc>().add(
              PriceListItemsEvent.getByPriceList(
                priceListId: widget.priceListId,
              ),
            );
          },
          icon: Icon(Icons.refresh, color: primary),
        ),
      ],
    );
  }

  Widget _buildSummary() {
    return BlocBuilder<PriceListItemsBloc, PriceListItemsState>(
      builder: (context, state) {
        final total = state.items.length;
        final (active, inactive) = PriceListItemRules.totals(state.items);

        return LayoutBuilder(
          builder: (context, constraints) {
            final count = constraints.maxWidth >= 600 ? 3 : 1;

            final cards = [
              _summaryCard(
                'إجمالي الأسعار',
                total.toString(),
                Icons.price_change_outlined,
                primary,
              ),
              _summaryCard(
                'الأسعار النشطة',
                active.toString(),
                Icons.check_circle_outline,
                secondary,
              ),
              _summaryCard(
                'الأسعار المتوقفة',
                inactive.toString(),
                Icons.pause_circle_outline,
                AppColors.warning,
              ),
            ];

            if (count == 1) {
              return Column(
                children: [
                  for (final card in cards) ...[
                    card,
                    const SizedBox(height: 8),
                  ],
                ],
              );
            }

            return Row(
              children: cards.map((card) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 10),
                    child: card,
                  ),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  Widget _summaryCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 25),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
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
    );
  }

  Widget _buildSearch() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'ابحث برقم المنتج أو رقم السعر...',
        prefixIcon: Icon(Icons.search, color: primary),
        suffixIcon: _searchController.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.close),
              ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDesktopTable(List<PriceListItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.surfaceContainerLow,
            ),
            columns: const [
              DataColumn(label: Text('رقم السعر')),
              DataColumn(label: Text('رقم المنتج')),
              DataColumn(label: Text('الوحدة')),
              DataColumn(label: Text('السعر')),
              DataColumn(label: Text('أقل كمية')),
              DataColumn(label: Text('أعلى كمية')),
              DataColumn(label: Text('الحالة')),
              DataColumn(label: Text('الإجراءات')),
            ],
            rows: items.map((item) {
              return DataRow(
                cells: [
                  DataCell(Text('#${item.id}')),
                  DataCell(Text('#${item.productId}')),
                  DataCell(Text(item.productUnitId?.toString() ?? 'أساسية')),
                  DataCell(
                    Text(
                      '${item.price.toStringAsFixed(2)} د.ل',
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  DataCell(Text(item.minimumQuantity.toString())),
                  DataCell(Text(item.maximumQuantity?.toString() ?? 'مفتوح')),
                  DataCell(_statusBadge(item.isActive)),
                  DataCell(_actions(item)),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileCard(PriceListItem item) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.inventory_2_outlined, color: primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المنتج #${item.productId}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'السعر #${item.id}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _statusBadge(item.isActive),
              _actions(item),
            ],
          ),
          const Divider(height: 22),
          Row(
            children: [
              Expanded(
                child: _detail('السعر', '${item.price.toStringAsFixed(2)} د.ل'),
              ),
              Expanded(
                child: _detail('أقل كمية', item.minimumQuantity.toString()),
              ),
              Expanded(
                child: _detail(
                  'أعلى كمية',
                  item.maximumQuantity?.toString() ?? 'مفتوح',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'الوحدة: ${item.productUnitId?.toString() ?? 'الوحدة الأساسية'}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ],
    );
  }

  Widget _statusBadge(bool active) {
    final color = active
        ? primary
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'نشط' : 'متوقف',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _actions(PriceListItem item) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'edit') {
          _showItemDialog(item: item);
        } else if (value == 'active') {
          context.read<PriceListItemsBloc>().add(
            PriceListItemsEvent.setActive(id: item.id, active: !item.isActive),
          );
        } else if (value == 'delete') {
          _confirmDelete(item);
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'edit', child: Text('تعديل السعر')),
        PopupMenuItem(
          value: 'active',
          child: Text(item.isActive ? 'إيقاف السعر' : 'تفعيل السعر'),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text(
            'حذف السعر',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sell_outlined,
            size: 65,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد أسعار في هذه القائمة',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'أضف المنتجات وحدد أسعارها',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String? error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            color: Theme.of(context).colorScheme.error,
            size: 45,
          ),
          const SizedBox(height: 10),
          Text(error ?? 'تعذر تحميل الأسعار'),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              context.read<PriceListItemsBloc>().add(
                PriceListItemsEvent.watchByPriceList(
                  priceListId: widget.priceListId,
                ),
              );
            },
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(PriceListItem item) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف سعر المنتج'),
        content: Text('هل تريد حذف السعر الخاص بالمنتج رقم ${item.productId}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              context.read<PriceListItemsBloc>().add(
                PriceListItemsEvent.delete(id: item.id),
              );
              Navigator.pop(dialogContext);
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : primary,
        ),
      );
  }
}
