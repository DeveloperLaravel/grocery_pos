
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/price_list_item.dart';
import '../bloc/price_list_items_bloc.dart';
import '../bloc/price_list_items_event.dart';
import '../bloc/price_list_items_state.dart';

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
  static const Color primary = Color(0xFF087F5B);
  static const Color secondary = Color(0xFF2B8C83);
  // static const Color gold = Color(0xFFD6A84F);
  static const Color background = Color(0xFFF5F8F6);

  final TextEditingController _searchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<PriceListItemsBloc>().add(
      PriceListItemsEvent.watchByPriceList(
        priceListId: widget.priceListId,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PriceListItem> _filterItems(
    List<PriceListItem> items,
  ) {
    final query = _searchController.text.trim();

    if (query.isEmpty) return items;

    return items.where((item) {
      return item.productId.toString().contains(query) ||
          item.id.toString().contains(query);
    }).toList();
  }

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
                  child: BlocConsumer<PriceListItemsBloc,
                      PriceListItemsState>(
                    listenWhen: (previous, current) =>
                        previous.errorMessage != current.errorMessage ||
                        previous.successMessage != current.successMessage,
                    listener: (context, state) {
                      if (state.errorMessage != null) {
                        _showMessage(
                          state.errorMessage!,
                          isError: true,
                        );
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
                        return const Center(
                          child: CircularProgressIndicator(
                            color: primary,
                          ),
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
                              separatorBuilder: (_, __) =>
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
          foregroundColor: Colors.white,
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
          icon: const Icon(Icons.arrow_forward, color: primary),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.inventory_2_outlined,
            color: primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'أسعار المنتجات',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF173B32),
                ),
              ),
              Text(
                widget.priceListName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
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
          icon: const Icon(Icons.refresh, color: primary),
        ),
      ],
    );
  }

  Widget _buildSummary() {
    return BlocBuilder<PriceListItemsBloc, PriceListItemsState>(
      builder: (context, state) {
        final total = state.items.length;
        final active = state.items.where((e) => e.isActive).length;
        final inactive = total - active;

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
                Colors.orange,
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

  Widget _summaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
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
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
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
        prefixIcon: const Icon(Icons.search, color: primary),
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
        fillColor: Colors.white,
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(
              const Color(0xFFF0F5F2),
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
                  DataCell(
                    Text(item.productUnitId?.toString() ?? 'أساسية'),
                  ),
                  DataCell(
                    Text(
                      '${item.price.toStringAsFixed(2)} د.ل',
                      style: const TextStyle(
                        color: primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  DataCell(Text(item.minimumQuantity.toString())),
                  DataCell(
                    Text(item.maximumQuantity?.toString() ?? 'مفتوح'),
                  ),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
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
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المنتج #${item.productId}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'السعر #${item.id}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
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
                child: _detail(
                  'السعر',
                  '${item.price.toStringAsFixed(2)} د.ل',
                ),
              ),
              Expanded(
                child: _detail(
                  'أقل كمية',
                  item.minimumQuantity.toString(),
                ),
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
              style: const TextStyle(
                color: Colors.grey,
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
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(bool active) {
    final color = active ? primary : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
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
            PriceListItemsEvent.setActive(
              id: item.id,
              active: !item.isActive,
            ),
          );
        } else if (value == 'delete') {
          _confirmDelete(item);
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: 'edit',
          child: Text('تعديل السعر'),
        ),
        PopupMenuItem(
          value: 'active',
          child: Text(item.isActive ? 'إيقاف السعر' : 'تفعيل السعر'),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Text(
            'حذف السعر',
            style: TextStyle(color: Colors.red),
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
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد أسعار في هذه القائمة',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'أضف المنتجات وحدد أسعارها',
            style: TextStyle(color: Colors.grey),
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
          const Icon(Icons.error_outline, color: Colors.red, size: 45),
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

  Future<void> _showItemDialog({PriceListItem? item}) async {
    final formKey = GlobalKey<FormState>();

    final productId = TextEditingController(
      text: item?.productId.toString() ?? '',
    );

    final unitId = TextEditingController(
      text: item?.productUnitId?.toString() ?? '',
    );

    final price = TextEditingController(
      text: item?.price.toString() ?? '',
    );

    final minimum = TextEditingController(
      text: item?.minimumQuantity.toString() ?? '1',
    );

    final maximum = TextEditingController(
      text: item?.maximumQuantity?.toString() ?? '',
    );

    bool active = item?.isActive ?? true;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                item == null ? 'إضافة سعر منتج' : 'تعديل سعر المنتج',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SizedBox(
                width: 460,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: productId,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'رقم المنتج',
                            helperText: 'أدخل معرف المنتج من قاعدة البيانات',
                            prefixIcon: Icon(Icons.inventory_2_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            final id = int.tryParse(value ?? '');
                            if (id == null || id <= 0) {
                              return 'أدخل رقم منتج صحيح';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: unitId,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'رقم وحدة المنتج (اختياري)',
                            helperText: 'اتركه فارغاً للوحدة الأساسية',
                            prefixIcon: Icon(Icons.straighten),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return null;
                            }
                            final id = int.tryParse(value);
                            if (id == null || id <= 0) {
                              return 'رقم الوحدة غير صحيح';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: price,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'سعر البيع (د.ل)',
                            prefixIcon: Icon(Icons.payments_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            final number = double.tryParse(value ?? '');
                            if (number == null || number < 0) {
                              return 'أدخل سعراً صحيحاً';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: minimum,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'أقل كمية',
                                  border: OutlineInputBorder(),
                                ),
                                validator: (value) {
                                  final number =
                                      double.tryParse(value ?? '');
                                  if (number == null || number <= 0) {
                                    return 'كمية غير صحيحة';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: maximum,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'أعلى كمية',
                                  hintText: 'مفتوح',
                                  border: OutlineInputBorder(),
                                ),
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().isEmpty) {
                                    return null;
                                  }

                                  final max = double.tryParse(value);
                                  final min = double.tryParse(minimum.text);

                                  if (max == null ||
                                      min == null ||
                                      max < min) {
                                    return 'يجب أن تكون أكبر من أقل كمية';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('السعر نشط'),
                          value: active,
                          activeThumbColor: primary,
                          onChanged: (value) {
                            setDialogState(() => active = value);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('إلغاء'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: primary,
                  ),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final now = DateTime.now();

                    final entity = PriceListItem(
                      id: item?.id ?? 0,
                      priceListId: widget.priceListId,
                      productId: int.parse(productId.text),
                      productUnitId: unitId.text.trim().isEmpty
                          ? null
                          : int.parse(unitId.text),
                      price: double.parse(price.text),
                      minimumQuantity: double.parse(minimum.text),
                      maximumQuantity: maximum.text.trim().isEmpty
                          ? null
                          : double.parse(maximum.text),
                      startsAt: item?.startsAt,
                      endsAt: item?.endsAt,
                      isActive: active,
                      createdAt: item?.createdAt ?? now,
                      updatedAt: now,
                    );

                    final bloc = context.read<PriceListItemsBloc>();

                    if (item == null) {
                      bloc.add(
                        PriceListItemsEvent.create(item: entity),
                      );
                    } else {
                      bloc.add(
                        PriceListItemsEvent.update(
                          id: item.id,
                          item: entity,
                        ),
                      );
                    }

                    Navigator.pop(dialogContext);
                  },
                  child: Text(item == null ? 'إضافة' : 'حفظ التعديلات'),
                ),
              ],
            );
          },
        );
      },
    );

    productId.dispose();
    unitId.dispose();
    price.dispose();
    minimum.dispose();
    maximum.dispose();
  }

  void _confirmDelete(PriceListItem item) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف سعر المنتج'),
        content: Text(
          'هل تريد حذف السعر الخاص بالمنتج رقم ${item.productId}؟',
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
          backgroundColor: isError ? Colors.red : primary,
        ),
      );
  }
}
