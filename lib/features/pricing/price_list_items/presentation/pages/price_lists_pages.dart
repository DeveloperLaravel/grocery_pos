import '../../../../../app/di/injection.dart';
import '../bloc/price_list_items_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../price_lists/domain/entities/price_list.dart';
import '../../../price_lists/presentation/bloc/price_lists_bloc.dart';
import '../../../price_lists/presentation/bloc/price_lists_event.dart';
import '../../../price_lists/presentation/bloc/price_lists_state.dart';
import 'price_list_items_page.dart';

class PriceListsPage extends StatefulWidget {
  const PriceListsPage({super.key});

  @override
  State<PriceListsPage> createState() => _PriceListsPageState();
}

class _PriceListsPageState extends State<PriceListsPage> {
  static const Color primary = Color(0xFF087F5B);
  static const Color secondary = Color(0xFF2B8C83);
  static const Color gold = Color(0xFFD6A84F);
  static const Color background = Color(0xFFF5F8F6);

  final TextEditingController _searchController = TextEditingController();

  String _filter = 'all';

  @override
  void initState() {
    super.initState();
    context.read<PriceListsBloc>().add(
          const PriceListsEvent.watch(),
        );
    context.read<PriceListsBloc>().add(
          const PriceListsEvent.getDefault(),
        );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PriceList> _filteredLists(PriceListsState state) {
    final query = _searchController.text.trim().toLowerCase();

    var lists = state.priceLists;

    if (_filter == 'active') {
      lists = lists.where((e) => e.isActive).toList();
    } else if (_filter == 'inactive') {
      lists = lists.where((e) => !e.isActive).toList();
    } else if (_filter == 'default') {
      lists = lists.where((e) => e.isDefault).toList();
    }

    if (query.isNotEmpty) {
      lists = lists.where((e) {
        return e.name.toLowerCase().contains(query) ||
            (e.code ?? '').toLowerCase().contains(query);
      }).toList();
    }

    return lists;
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
                _buildSearch(),
                const SizedBox(height: 16),
                _buildFilters(),
                const SizedBox(height: 18),
                Expanded(
                  child: BlocConsumer<PriceListsBloc, PriceListsState>(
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

                      if (state.successMessage != null ||
                          state.errorMessage != null) {
                        context.read<PriceListsBloc>().add(
                              const PriceListsEvent.clearMessages(),
                            );
                      }
                    },
                    builder: (context, state) {
                      if (state.status == PriceListsStatus.loading &&
                          state.priceLists.isEmpty) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: primary,
                          ),
                        );
                      }

                      if (state.status == PriceListsStatus.failure &&
                          state.priceLists.isEmpty) {
                        return _buildError(state.errorMessage);
                      }

                      final lists = _filteredLists(state);

                      if (lists.isEmpty) {
                        return _buildEmpty();
                      }

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 1100
                              ? 3
                              : constraints.maxWidth >= 700
                                  ? 2
                                  : 1;

                          return GridView.builder(
                            itemCount: lists.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 190,
                            ),
                            itemBuilder: (context, index) {
                              return _buildPriceListCard(
                                lists[index],
                                state.isSubmitting,
                              );
                            },
                          );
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
          heroTag: 'price-lists-add',
          onPressed: () => _showPriceListDialog(),
          backgroundColor: primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('قائمة أسعار جديدة'),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.price_change_rounded,
            color: primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'قوائم الأسعار',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF173B32),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'إدارة أسعار البيع والتجزئة والجملة',
                style: TextStyle(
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
            context.read<PriceListsBloc>().add(
                  const PriceListsEvent.load(),
                );
          },
          icon: const Icon(Icons.refresh, color: primary),
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'ابحث باسم القائمة أو الرمز...',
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
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildFilters() {
    final filters = {
      'all': 'الكل',
      'active': 'نشطة',
      'inactive': 'متوقفة',
      'default': 'افتراضية',
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.entries.map((entry) {
          final selected = _filter == entry.key;

          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(entry.value),
              selected: selected,
              onSelected: (_) {
                setState(() => _filter = entry.key);
              },
              selectedColor: primary.withValues(alpha: 0.15),
              labelStyle: TextStyle(
                color: selected ? primary : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide(
                color: selected ? primary : Colors.grey.shade300,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPriceListCard(
    PriceList item,
    bool isSubmitting,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _openItems(item),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: item.isDefault
                ? gold.withValues(alpha: 0.8)
                : Colors.grey.shade200,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.025),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.sell_outlined,
                    color: primary,
                  ),
                ),
                const Spacer(),
                if (item.isDefault) _badge('افتراضية', gold),
                const SizedBox(width: 5),
                _badge(
                  item.isActive ? 'نشطة' : 'متوقفة',
                  item.isActive ? primary : Colors.grey,
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') {
                      _showPriceListDialog(item: item);
                    } else if (value == 'default') {
                      _confirmDefault(item);
                    } else if (value == 'active') {
                      context.read<PriceListsBloc>().add(
                            PriceListsEvent.setActive(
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
                      child: Text('تعديل'),
                    ),
                    if (!item.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: Text('تعيين كافتراضية'),
                      ),
                    PopupMenuItem(
                      value: 'active',
                      child: Text(
                        item.isActive ? 'إيقاف القائمة' : 'تفعيل القائمة',
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'حذف',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Color(0xFF173B32),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'الرمز: ${item.code ?? '-'}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  _typeName(item.listType),
                  style: const TextStyle(
                    color: secondary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                const Text(
                  'إدارة الأسعار',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 5),
                const Icon(
                  Icons.arrow_back_ios_new,
                  size: 13,
                  color: primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _typeName(String type) {
    switch (type) {
      case 'retail':
        return 'تجزئة';
      case 'wholesale':
        return 'جملة';
      case 'special':
        return 'خاصة';
      case 'promotional':
        return 'عروض';
      default:
        return type;
    }
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.price_change_outlined,
            size: 65,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد قوائم أسعار',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'ابدأ بإضافة قائمة أسعار جديدة',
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
          Text(error ?? 'حدث خطأ أثناء تحميل البيانات'),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              context.read<PriceListsBloc>().add(
                    const PriceListsEvent.load(),
                  );
            },
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  Future<void> _showPriceListDialog({PriceList? item}) async {
    final formKey = GlobalKey<FormState>();

    final name = TextEditingController(text: item?.name ?? '');
    final code = TextEditingController(text: item?.code ?? '');
    final description = TextEditingController(text: item?.description ?? '');

    String type = item?.listType ?? 'retail';
    bool active = item?.isActive ?? true;
    bool isDefault = item?.isDefault ?? false;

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
                item == null ? 'إضافة قائمة أسعار' : 'تعديل قائمة الأسعار',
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
                        _field(
                          name,
                          'اسم القائمة',
                          validator: (v) => v == null || v.trim().isEmpty
                              ? 'اسم القائمة مطلوب'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        _field(code, 'رمز القائمة'),
                        const SizedBox(height: 12),
                        _field(description, 'الوصف', maxLines: 2),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          // ignore: deprecated_member_use
                          value: type,
                          decoration: const InputDecoration(
                            labelText: 'نوع القائمة',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'retail',
                              child: Text('تجزئة'),
                            ),
                            DropdownMenuItem(
                              value: 'wholesale',
                              child: Text('جملة'),
                            ),
                            DropdownMenuItem(
                              value: 'special',
                              child: Text('خاصة'),
                            ),
                            DropdownMenuItem(
                              value: 'promotional',
                              child: Text('عروض'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setDialogState(() => type = v);
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('القائمة نشطة'),
                          value: active,
                          activeThumbColor: primary,
                          onChanged: (v) {
                            setDialogState(() => active = v);
                          },
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('القائمة الافتراضية'),
                          value: isDefault,
                          activeThumbColor: gold,
                          onChanged: (v) {
                            setDialogState(() => isDefault = v);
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

                    final priceList = PriceList(
                      id: item?.id ?? 0,
                      name: name.text.trim(),
                      code: code.text.trim().isEmpty ? null : code.text.trim(),
                      description: description.text.trim().isEmpty
                          ? null
                          : description.text.trim(),
                      listType: type,
                      customerId: item?.customerId,
                      isDefault: isDefault,
                      isActive: active,
                      startsAt: item?.startsAt,
                      endsAt: item?.endsAt,
                      createdAt: item?.createdAt ?? now,
                      updatedAt: now,
                    );

                    final bloc = context.read<PriceListsBloc>();

                    if (item == null) {
                      bloc.add(
                        PriceListsEvent.create(priceList: priceList),
                      );
                    } else {
                      bloc.add(
                        PriceListsEvent.update(
                          id: item.id,
                          priceList: priceList,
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

    name.dispose();
    code.dispose();
    description.dispose();
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _confirmDefault(PriceList item) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('القائمة الافتراضية'),
        content: Text(
          'هل تريد تعيين "${item.name}" كقائمة الأسعار الافتراضية؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              context.read<PriceListsBloc>().add(
                    PriceListsEvent.setDefault(id: item.id),
                  );
              Navigator.pop(dialogContext);
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(PriceList item) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف قائمة الأسعار'),
        content: Text(
          'هل أنت متأكد من حذف "${item.name}"؟ سيتم حذف أسعار المنتجات المرتبطة بها أيضاً بسبب علاقة قاعدة البيانات.',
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
              context.read<PriceListsBloc>().add(
                    PriceListsEvent.delete(id: item.id),
                  );
              Navigator.pop(dialogContext);
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _openItems(PriceList item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<PriceListItemsBloc>(),
          child: PriceListItemsPage(
              priceListId: item.id, priceListName: item.name),
        ),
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
