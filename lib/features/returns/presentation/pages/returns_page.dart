
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as flutter;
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

// ============================================================
// RETURNS PAGE
// ============================================================

class ReturnsPage extends StatelessWidget {
  const ReturnsPage({super.key});

  static const Color primary = Color(0xFF087F5B);
  static const Color secondary = Color(0xFF2B8C83);
  static const Color gold = Color(0xFFD6A84F);
  static const Color background = Color(0xFFF5F8F6);
  static const Color textColor = Color(0xFF26332D);

  static const String font = 'Cairo';

  static TextStyle get defaultStyle => const TextStyle(
        fontFamily: font,
      );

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

// ============================================================
// RETURNS VIEW
// ============================================================

class _ReturnsView extends StatefulWidget {
  const _ReturnsView();

  @override
  State<_ReturnsView> createState() => _ReturnsViewState();
}

class _ReturnsViewState extends State<_ReturnsView> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedStatus = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      // استخدام TextDirection الخاص بـ Flutter صراحةً
      textDirection: flutter.TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ReturnsPage.background,

        // ==================================================
        // APP BAR
        // ==================================================

        appBar: AppBar(
          backgroundColor: ReturnsPage.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          title: const Text(
            'إدارة المرتجعات',
            style: TextStyle(
              fontFamily: ReturnsPage.font,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),

        // ==================================================
        // BODY
        // ==================================================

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
                        _reload();

                        // انتظار تحديث الحالة عبر BlocBuilder
                        await Future<void>.delayed(
                          const Duration(milliseconds: 500),
                        );
                      },
                      child: ListView.builder(
                        physics:
                            const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final item = filtered[index];

                          return _ReturnCard(
                            returnData: item,
                            onTap: () => _showDetails(item),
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

        // ==================================================
        // FLOATING ACTION BUTTON
        // ==================================================

        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'returns-add',
          backgroundColor: ReturnsPage.primary,
          foregroundColor: Colors.white,
          elevation: 4,
          onPressed: _showCreateDialog,
          icon: const Icon(Icons.add),
          label: const Text(
            'مرتجع جديد',
            style: TextStyle(
              fontFamily: ReturnsPage.font,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // RELOAD
  // ==========================================================

  void _reload() {
    context.read<ReturnsBloc>().add(
          const ReturnsEvent.loadAll(),
        );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeader() {
    return BlocBuilder<ReturnsBloc, ReturnsState>(
      builder: (context, state) {
        final total = state.returns.fold<double>(
          0,
          (sum, item) => sum + item.totalAmount,
        );

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                ReturnsPage.primary,
                ReturnsPage.secondary,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: ReturnsPage.primary.withOpacity(.16),
                blurRadius: 14,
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
                        fontFamily: ReturnsPage.font,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Directionality(
                      textDirection: flutter.TextDirection.ltr,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '${_money(total)} د.ل',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            fontFamily: ReturnsPage.font,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${state.returns.length} مرتجع',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontFamily: ReturnsPage.font,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.white.withOpacity(.15),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: const Icon(
                  Icons.assignment_return,
                  color: Colors.white,
                  size: 33,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // SEARCH
  // ==========================================================

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        textDirection: flutter.TextDirection.rtl,
        onChanged: (_) => setState(() {}),
        style: const TextStyle(
          fontFamily: ReturnsPage.font,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: 'ابحث برقم المرتجع...',
          hintStyle: const TextStyle(
            fontFamily: ReturnsPage.font,
            fontSize: 13,
          ),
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
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: ReturnsPage.primary,
              width: 1.4,
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // FILTERS
  // ==========================================================

  Widget _buildFilters() {
    const filters = [
      ('all', 'الكل', Icons.list_alt),
      ('draft', 'مسودة', Icons.edit_note),
      ('confirmed', 'مؤكد', Icons.check_circle_outline),
      ('cancelled', 'ملغي', Icons.cancel_outlined),
    ];

    return SizedBox(
      height: 65,
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        scrollDirection: Axis.horizontal,
        children: filters.map((filter) {
          final selected = _selectedStatus == filter.$1;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: ChoiceChip(
              avatar: Icon(
                filter.$3,
                size: 17,
                color: selected
                    ? Colors.white
                    : ReturnsPage.primary,
              ),
              label: Text(
                filter.$2,
                style: TextStyle(
                  fontFamily: ReturnsPage.font,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? Colors.white
                      : ReturnsPage.textColor,
                ),
              ),
              selected: selected,
              selectedColor: ReturnsPage.primary,
              backgroundColor: Colors.white,
              showCheckmark: false,
              side: BorderSide(
                color: selected
                    ? ReturnsPage.primary
                    : Colors.grey.shade200,
              ),
              onSelected: (_) {
                setState(() {
                  _selectedStatus = filter.$1;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  // ==========================================================
  // FILTER RETURNS
  // ==========================================================

  List<ReturnEntity> _filterReturns(
    List<ReturnEntity> returns,
  ) {
    var result = returns;

    if (_selectedStatus != 'all') {
      result = result.where((item) {
        return item.status.toLowerCase() == _selectedStatus;
      }).toList();
    }

    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((item) {
        return item.returnNumber.toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: ReturnsPage.primary.withOpacity(.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.assignment_return_outlined,
                size: 52,
                color: ReturnsPage.primary,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'لا توجد مرتجعات',
              style: TextStyle(
                fontFamily: ReturnsPage.font,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: ReturnsPage.textColor,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'ستظهر المرتجعات المسجلة هنا',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontFamily: ReturnsPage.font,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 15),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: ReturnsPage.font,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: ReturnsPage.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
              label: const Text(
                'إعادة المحاولة',
                style: TextStyle(fontFamily: ReturnsPage.font),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // RETURN DETAILS
  // ==========================================================

  void _showDetails(ReturnEntity item) {
    final bloc = context.read<ReturnItemsBloc>();

    bloc.add(
      ReturnItemsEvent.loadByReturnId(
        returnId: item.id,
      ),
    );

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ReturnsPage.background,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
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

  // ==========================================================
  // CREATE RETURN
  // ==========================================================

  void _showCreateDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          'إنشاء المرتجع يحتاج اختيار فاتورة البيع وأصنافها.',
          style: TextStyle(fontFamily: ReturnsPage.font),
        ),
      ),
    );
  }

  // ==========================================================
  // CONFIRM RETURN
  // ==========================================================

  Future<void> _confirmReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'تأكيد المرتجع',
      message: 'هل تريد تأكيد هذا المرتجع؟',
      confirmText: 'تأكيد',
      color: ReturnsPage.primary,
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.confirm(
            returnId: item.id,
            confirmedBy: 0,
          ),
        );
  }

  // ==========================================================
  // CANCEL RETURN
  // ==========================================================

  Future<void> _cancelReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'إلغاء المرتجع',
      message: 'هل أنت متأكد من إلغاء هذا المرتجع؟',
      confirmText: 'إلغاء المرتجع',
      color: Colors.red,
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.cancel(
            returnId: item.id,
            cancelledBy: 0,
          ),
        );
  }

  // ==========================================================
  // DELETE DRAFT
  // ==========================================================

  Future<void> _deleteDraft(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'حذف المسودة',
      message: 'هل تريد حذف مسودة المرتجع نهائياً؟',
      confirmText: 'حذف',
      color: Colors.red,
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
          ReturnsEvent.deleteDraft(
            returnId: item.id,
          ),
        );
  }

  // ==========================================================
  // CONFIRMATION DIALOG
  // ==========================================================

  Future<bool> _askConfirmation({
    required String title,
    required String message,
    required String confirmText,
    required Color color,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontFamily: ReturnsPage.font,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            message,
            style: const TextStyle(
              fontFamily: ReturnsPage.font,
              fontSize: 14,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'رجوع',
                style: TextStyle(
                  fontFamily: ReturnsPage.font,
                  color: Colors.grey,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                confirmText,
                style: const TextStyle(
                  fontFamily: ReturnsPage.font,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  // ==========================================================
  // HELPERS
  // ==========================================================

  String _money(double value) {
    return NumberFormat('#,##0.00', 'en').format(value);
  }
}

// ============================================================
// RETURN CARD
// ============================================================

class _ReturnCard extends StatelessWidget {
  final ReturnEntity returnData;
  final VoidCallback onTap;

  const _ReturnCard({
    required this.returnData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final status = returnData.status.toLowerCase();
    final color = _statusColor(status);

    return Card(
      margin: const EdgeInsets.only(bottom: 13),
      color: Colors.white,
      elevation: 1,
      // ignore: deprecated_member_use
      shadowColor: Colors.black.withOpacity(.04),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(
          color: Colors.grey.shade100,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(17),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              // ============================================
              // TOP SECTION
              // ============================================

              Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: ReturnsPage.primary.withOpacity(.09),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.assignment_return,
                      color: ReturnsPage.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Directionality(
                          textDirection: flutter.TextDirection.ltr,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              returnData.returnNumber,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                fontFamily: ReturnsPage.font,
                                color: ReturnsPage.textColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'فاتورة بيع رقم: ${returnData.saleId}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                            fontFamily: ReturnsPage.font,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _StatusBadge(
                    status: status,
                    color: color,
                  ),
                ],
              ),

              const Divider(height: 25),

              // ============================================
              // AMOUNT
              // ============================================

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'قيمة المرتجع',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontFamily: ReturnsPage.font,
                      fontSize: 13,
                    ),
                  ),
                  Directionality(
                    textDirection: flutter.TextDirection.ltr,
                    child: Text(
                      '${NumberFormat('#,##0.00', 'en').format(returnData.totalAmount)} د.ل',
                      style: const TextStyle(
                        color: ReturnsPage.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: ReturnsPage.font,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              // ============================================
              // DATE AND DETAILS
              // ============================================

              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 15,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 7),
                  Directionality(
                    textDirection: flutter.TextDirection.ltr,
                    child: Text(
                      _dateText(returnData),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        fontFamily: ReturnsPage.font,
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'التفاصيل',
                    style: TextStyle(
                      color: ReturnsPage.primary,
                      fontWeight: FontWeight.bold,
                      fontFamily: ReturnsPage.font,
                      fontSize: 12,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_left,
                    color: ReturnsPage.primary,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  static Color _statusColor(String status) {
    switch (status) {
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

  // ==========================================================
  // DATE FORMAT
  // ==========================================================

  static String _dateText(ReturnEntity item) {
    return DateFormat('yyyy/MM/dd', 'en').format(
      item.createdAt,
    );
  }
}

// ============================================================
// STATUS BADGE
// ============================================================

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const _StatusBadge({
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: color.withOpacity(.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          fontFamily: ReturnsPage.font,
        ),
      ),
    );
  }

  String get _label {
    switch (status) {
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
}

// ============================================================
// RETURN DETAILS SHEET
// ============================================================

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
    return Directionality(
      textDirection: flutter.TextDirection.rtl,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: .85,
        minChildSize: .5,
        maxChildSize: .95,
        builder: (context, scrollController) {
          return Column(
            children: [
              // ============================================
              // HANDLE
              // ============================================

              const SizedBox(height: 10),

              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              // ============================================
              // HEADER
              // ============================================

              Padding(
                padding: const EdgeInsets.all(17),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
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
                          const Text(
                            'تفاصيل المرتجع',
                            style: TextStyle(
                              fontFamily: ReturnsPage.font,
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            returnData.returnNumber,
                            style: const TextStyle(
                              fontFamily: ReturnsPage.font,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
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

              // ============================================
              // RETURN ITEMS
              // ============================================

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

                    if (state.errorMessage != null &&
                        state.items.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            state.errorMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: ReturnsPage.font,
                            ),
                          ),
                        ),
                      );
                    }

                    if (state.items.isEmpty) {
                      return const Center(
                        child: Text(
                          'لا توجد أصناف مسجلة لهذا المرتجع',
                          style: TextStyle(
                            fontFamily: ReturnsPage.font,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: state.items.length + 1,
                      itemBuilder: (context, index) {
                        if (index == state.items.length) {
                          return _totalSection(
                            returnData.totalAmount,
                          );
                        }

                        return _ReturnItemTile(
                          item: state.items[index],
                        );
                      },
                    );
                  },
                ),
              ),

              // ============================================
              // ACTIONS
              // ============================================

              _buildActions(context),
            ],
          );
        },
      ),
    );
  }

  // ==========================================================
  // TOTAL SECTION
  // ==========================================================

  Widget _totalSection(double total) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: ReturnsPage.primary.withOpacity(.08),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          // ignore: deprecated_member_use
          color: ReturnsPage.primary.withOpacity(.12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'إجمالي المرتجع',
            style: TextStyle(
              fontFamily: ReturnsPage.font,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Directionality(
            textDirection: flutter.TextDirection.ltr,
            child: Text(
              '${NumberFormat('#,##0.00', 'en').format(total)} د.ل',
              style: const TextStyle(
                color: ReturnsPage.primary,
                fontFamily: ReturnsPage.font,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // ACTIONS
  // ==========================================================

  Widget _buildActions(BuildContext context) {
    final status = returnData.status.toLowerCase();

    if (status == 'cancelled') {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            'هذا المرتجع ملغي',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.red,
              fontFamily: ReturnsPage.font,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    if (status == 'confirmed') {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton.icon(
            onPressed: onCancel,
            icon: const Icon(Icons.cancel_outlined),
            label: const Text(
              'إلغاء المرتجع',
              style: TextStyle(
                fontFamily: ReturnsPage.font,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      );
    }

    if (status != 'draft') {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // DELETE DRAFT

          Expanded(
            child: OutlinedButton.icon(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
              label: const Text(
                'حذف المسودة',
                style: TextStyle(
                  fontFamily: ReturnsPage.font,
                  fontSize: 12,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                minimumSize: const Size(0, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          // CONFIRM RETURN

          Expanded(
            child: ElevatedButton.icon(
              onPressed: onConfirm,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'تأكيد المرتجع',
                style: TextStyle(
                  fontFamily: ReturnsPage.font,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ReturnsPage.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// RETURN ITEM TILE
// ============================================================

class _ReturnItemTile extends StatelessWidget {
  final ReturnItemEntity item;

  const _ReturnItemTile({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.shade100,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: ReturnsPage.primary.withOpacity(.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: ReturnsPage.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.productName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: ReturnsPage.font,
                    fontSize: 13,
                    color: ReturnsPage.textColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          const Divider(height: 1),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الكمية المرتجعة',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontFamily: ReturnsPage.font,
                  fontSize: 12,
                ),
              ),
              Text(
                '${item.quantity}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: ReturnsPage.font,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'قيمة الصنف',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontFamily: ReturnsPage.font,
                  fontSize: 12,
                ),
              ),
              Directionality(
                textDirection: flutter.TextDirection.ltr,
                child: Text(
                  '${NumberFormat('#,##0.00', 'en').format(item.totalAmount)} د.ل',
                  style: const TextStyle(
                    color: ReturnsPage.primary,
                    fontWeight: FontWeight.bold,
                    fontFamily: ReturnsPage.font,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
