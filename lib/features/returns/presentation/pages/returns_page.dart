
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/di/injection.dart';
import '../../domain/entities/return_entity.dart';
import '../../domain/entities/return_item_entity.dart';
import '../bloc/return_items_bloc.dart';
import '../bloc/return_items_event.dart';
import '../bloc/return_items_state.dart';
import '../bloc/returns_bloc.dart';
import '../bloc/returns_event.dart';
import '../bloc/returns_state.dart';

class ReturnsPage extends StatelessWidget {
  const ReturnsPage({super.key});

  static const Color primary = Color(0xFF087F5B);
  static const Color secondary = Color(0xFF2B8C83);
  static const Color gold = Color(0xFFD6A84F);
  static const Color background = Color(0xFFF5F8F6);
  static const Color textColor = Color(0xFF26332D);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<ReturnsBloc>()
            ..add(const ReturnsEvent.loadAll()),
        ),
        BlocProvider(
          create: (_) => getIt<ReturnItemsBloc>(),
        ),
      ],
      child: const _ReturnsView(),
    );
  }
}

class _ReturnsView extends StatefulWidget {
  const _ReturnsView();

  @override
  State<_ReturnsView> createState() => _ReturnsViewState();
}

class _ReturnsViewState extends State<_ReturnsView> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedStatus = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ReturnsPage.background,
        appBar: AppBar(
          backgroundColor: ReturnsPage.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'إدارة المرتجعات',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<ReturnsBloc>().add(
                      const ReturnsEvent.loadAll(),
                    );
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildSearch(),
              _buildFilters(),
              Expanded(
                child: BlocBuilder<ReturnsBloc, ReturnsState>(
                  builder: (context, state) {
                    if (state.isLoading && state.returns.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ReturnsPage.primary,
                        ),
                      );
                    }

                    if (state.errorMessage != null &&
                        state.returns.isEmpty) {
                      return _buildError(state.errorMessage!);
                    }

                    final filtered = _filterReturns(state.returns);

                    if (filtered.isEmpty) {
                      return _buildEmpty();
                    }

                    return RefreshIndicator(
                      color: ReturnsPage.primary,
                      onRefresh: () async {
                        context.read<ReturnsBloc>().add(
                              const ReturnsEvent.loadAll(),
                            );
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          return _ReturnCard(
                            returnData: filtered[index],
                            onTap: () => _showDetails(filtered[index]),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: ReturnsPage.primary,
          foregroundColor: Colors.white,
          onPressed: _showCreateDialog,
          icon: const Icon(Icons.add),
          label: const Text(
            'مرتجع جديد',
            style: TextStyle(fontFamily: 'Cairo'),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return BlocBuilder<ReturnsBloc, ReturnsState>(
      builder: (context, state) {
        final total = state.returns.fold<double>(
          0,
          (sum, item) => sum + _returnAmount(item),
        );

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                ReturnsPage.primary,
                ReturnsPage.secondary,
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: ReturnsPage.primary.withOpacity(.16),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'إجمالي المرتجعات',
                      style: TextStyle(
                        color: Colors.white70,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${_money(total)} د.ل',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${state.returns.length} مرتجع',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.assignment_return,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'ابحث برقم المرتجع...',
          hintStyle: const TextStyle(fontFamily: 'Cairo'),
          prefixIcon: const Icon(
            Icons.search,
            color: ReturnsPage.primary,
          ),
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
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    const filters = [
      ('all', 'الكل'),
      ('draft', 'مسودة'),
      ('confirmed', 'مؤكد'),
      ('cancelled', 'ملغي'),
    ];

    return SizedBox(
      height: 58,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        scrollDirection: Axis.horizontal,
        children: filters.map((filter) {
          final selected = _selectedStatus == filter.$1;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: ChoiceChip(
              label: Text(
                filter.$2,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: selected ? Colors.white : ReturnsPage.textColor,
                ),
              ),
              selected: selected,
              selectedColor: ReturnsPage.primary,
              backgroundColor: Colors.white,
              onSelected: (_) {
                setState(() => _selectedStatus = filter.$1);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  List<ReturnEntity> _filterReturns(List<ReturnEntity> returns) {
    var result = returns;

    if (_selectedStatus != 'all') {
      result = result.where((item) {
        return _status(item).toLowerCase() == _selectedStatus;
      }).toList();
    }

    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((item) {
        return _returnNumber(item).toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_return_outlined,
            size: 70,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد مرتجعات',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'ستظهر المرتجعات المسجلة هنا',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 48),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                context.read<ReturnsBloc>().add(
                      const ReturnsEvent.loadAll(),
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

  void _showDetails(ReturnEntity item) {
    final bloc = context.read<ReturnItemsBloc>();
    bloc.add(
      ReturnItemsEvent.loadByReturnId(returnId: _returnId(item)),
    );

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ReturnsPage.background,
      builder: (sheetContext) {
        return BlocProvider.value(
          value: bloc,
          child: _ReturnDetailsSheet(
            returnData: item,
            onConfirm: () {
              Navigator.pop(sheetContext);
              _confirmReturn(item);
            },
            onCancel: () {
              Navigator.pop(sheetContext);
              _cancelReturn(item);
            },
            onDelete: () {
              Navigator.pop(sheetContext);
              _deleteDraft(item);
            },
          ),
        );
      },
    );
  }

  void _showCreateDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'إنشاء المرتجع يحتاج اختيار فاتورة البيع وأصنافها.',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
      ),
    );
  }

  Future<void> _confirmReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'تأكيد المرتجع',
      message: 'هل تريد تأكيد هذا المرتجع؟',
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.confirm(returnId: _returnId(item), confirmedBy: 0),
        );
  }

  Future<void> _cancelReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'إلغاء المرتجع',
      message: 'هل تريد إلغاء هذا المرتجع؟',
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.cancel(returnId: _returnId(item), cancelledBy: 0),
        );
  }

  Future<void> _deleteDraft(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'حذف المسودة',
      message: 'هل تريد حذف مسودة المرتجع؟',
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.deleteDraft(returnId: _returnId(item)),
        );
  }

  Future<bool> _askConfirmation({
    required String title,
    required String message,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            title,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          content: Text(
            message,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('رجوع'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ReturnsPage.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('تأكيد'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  int _returnId(ReturnEntity item) => item.id;

  String _returnNumber(ReturnEntity item) => item.returnNumber;

  String _status(ReturnEntity item) => item.status;

  double _returnAmount(ReturnEntity item) => item.totalAmount;

  String _money(double value) =>
      NumberFormat('#,##0.00', 'en').format(value);
}

class _ReturnCard extends StatelessWidget {
  final ReturnEntity returnData;
  final VoidCallback onTap;

  const _ReturnCard({
    required this.returnData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final status = returnData.status;
    final color = _statusColor(status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: ReturnsPage.primary.withOpacity(.09),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.assignment_return,
                      color: ReturnsPage.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          returnData.returnNumber,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'فاتورة بيع رقم: ${returnData.saleId}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _statusLabel(status),
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'قيمة المرتجع',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  Text(
                    '${NumberFormat('#,##0.00').format(returnData.totalAmount)} د.ل',
                    style: const TextStyle(
                      color: ReturnsPage.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _dateText(returnData),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'التفاصيل',
                    style: TextStyle(
                      color: ReturnsPage.primary,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const Icon(
                    Icons.chevron_left,
                    color: ReturnsPage.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'draft':
        return Colors.orange;
      default:
        return Colors.blueGrey;
    }
  }

  static String _statusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return 'مؤكد';
      case 'cancelled':
        return 'ملغي';
      case 'draft':
        return 'مسودة';
      default:
        return status;
    }
  }

  static String _dateText(ReturnEntity item) {
    return DateFormat('yyyy/MM/dd').format(item.returnDate);
  }
}

class _ReturnDetailsSheet extends StatelessWidget {
  final ReturnEntity returnData;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  const _ReturnDetailsSheet({
    required this.returnData,
    required this.onConfirm,
    required this.onCancel,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: .85,
        minChildSize: .5,
        maxChildSize: .95,
        builder: (context, scrollController) {
          return Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(
                      Icons.assignment_return,
                      color: ReturnsPage.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'تفاصيل ${returnData.returnNumber}',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: BlocBuilder<ReturnItemsBloc, ReturnItemsState>(
                  builder: (context, state) {
                    if (state.isLoading && state.items.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ReturnsPage.primary,
                        ),
                      );
                    }

                    if (state.items.isEmpty) {
                      return const Center(
                        child: Text(
                          'لا توجد أصناف مسجلة لهذا المرتجع',
                          style: TextStyle(fontFamily: 'Cairo'),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: state.items.length + 1,
                      itemBuilder: (context, index) {
                        if (index == state.items.length) {
                          return _totalSection(returnData.totalAmount);
                        }

                        return _ReturnItemTile(item: state.items[index]);
                      },
                    );
                  },
                ),
              ),
              _buildActions(context),
            ],
          );
        },
      ),
    );
  }

  Widget _totalSection(double total) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ReturnsPage.primary.withOpacity(.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'الإجمالي',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${NumberFormat('#,##0.00').format(total)} د.ل',
            style: const TextStyle(
              color: ReturnsPage.primary,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final status = returnData.status.toLowerCase();

    if (status != 'draft') {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: status == 'confirmed' ? onCancel : null,
            child: const Text(
              'إلغاء المرتجع',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
              label: const Text(
                'حذف المسودة',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: onConfirm,
              icon: const Icon(Icons.check),
              label: const Text(
                'تأكيد المرتجع',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ReturnsPage.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReturnItemTile extends StatelessWidget {
  final ReturnItemEntity item;

  const _ReturnItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.productName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الكمية: ${item.quantity}',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontFamily: 'Cairo',
                ),
              ),
              Text(
                '${NumberFormat('#,##0.00').format(item.totalAmount)} د.ل',
                style: const TextStyle(
                  color: ReturnsPage.primary,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
