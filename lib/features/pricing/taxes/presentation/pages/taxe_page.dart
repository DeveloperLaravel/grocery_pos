
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';
import '../../../../../app/theme/app_colors.dart';

import '../../domain/entities/tax.dart';
import '../bloc/taxes_bloc.dart';
import '../bloc/taxes_event.dart';
import '../bloc/taxes_state.dart';

class TaxesPage extends StatelessWidget {
  const TaxesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaxesBloc>()
        ..add(const TaxEvent.watchAll()),
      child: const _TaxesView(),
    );
  }
}

class _TaxesView extends StatefulWidget {
  const _TaxesView();

  @override
  State<_TaxesView> createState() => _TaxesViewState();
}

class _TaxesViewState extends State<_TaxesView> {
  final TextEditingController _searchController =
      TextEditingController();

  String _filter = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // =====================================================
  // FILTER
  // =====================================================

  List<Tax> _filteredTaxes(List<Tax> taxes) {
    final query = _searchController.text.trim().toLowerCase();

    return taxes.where((tax) {
      final matchesSearch = query.isEmpty ||
          tax.name.toLowerCase().contains(query) ||
          (tax.code?.toLowerCase().contains(query) ?? false);

      final matchesFilter = switch (_filter) {
        'active' => tax.isActive,
        'inactive' => !tax.isActive,
        _ => true,
      };

      return matchesSearch && matchesFilter;
    }).toList();
  }

  // =====================================================
  // SEARCH
  // =====================================================

  void _onSearch(String value) {
    setState(() {});
  }

  // =====================================================
  // ADD TAX
  // =====================================================

  Future<void> _addTax() async {
    final tax = await showDialog<Tax>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _TaxFormDialog(),
    );

    if (!mounted || tax == null) return;

    context.read<TaxesBloc>().add(
      TaxEvent.create(tax),
    );
  }

  // =====================================================
  // EDIT TAX
  // =====================================================

  Future<void> _editTax(Tax tax) async {
    final updatedTax = await showDialog<Tax>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TaxFormDialog(tax: tax),
    );

    if (!mounted || updatedTax == null) return;

    context.read<TaxesBloc>().add(
      TaxEvent.update(
        id: tax.id,
        tax: updatedTax,
      ),
    );
  }

  // =====================================================
  // DELETE TAX
  // =====================================================

  Future<void> _deleteTax(Tax tax) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف الضريبة'),
          content: Text(
            'هل أنت متأكد من حذف ضريبة "${tax.name}"؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                false,
              ),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () => Navigator.pop(
                dialogContext,
                true,
              ),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    context.read<TaxesBloc>().add(
      TaxEvent.delete(tax.id),
    );
  }

  // =====================================================
  // TOGGLE ACTIVE
  // =====================================================

  void _toggleActive(Tax tax, bool value) {
    context.read<TaxesBloc>().add(
      TaxEvent.setActive(
        id: tax.id,
        active: value,
      ),
    );
  }

  // =====================================================
  // CLEAR SEARCH
  // =====================================================

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final scheme = theme.colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,

        // ===============================================
        // APP BAR
        // ===============================================

        appBar: AppBar(
          title: const Text(
            'إدارة الضرائب',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontFamily: 'Cairo',
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<TaxesBloc>().add(
                  const TaxEvent.loadAll(),
                );
              },
              icon: const Icon(Icons.refresh_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),

        // ===============================================
        // BODY
        // ===============================================

        body: BlocConsumer<TaxesBloc, TaxesState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,

          listener: (context, state) {
            final message = state.successMessage ??
                state.errorMessage;

            if (message == null || message.isEmpty) return;

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: state.errorMessage != null
                      ? Colors.red.shade700
                      : AppColors.primary,
                ),
              );

            context.read<TaxesBloc>().add(
              const TaxEvent.clearMessages(),
            );
          },

          builder: (context, state) {
            final taxes = _filteredTaxes(state.taxes);

            return Column(
              children: [
                if (state.isLoading)
                  const LinearProgressIndicator(
                    minHeight: 2,
                  ),

                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<TaxesBloc>().add(
                        const TaxEvent.loadAll(),
                      );
                    },
                    child: CustomScrollView(
                      physics:
                          const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        // HEADER
                        SliverToBoxAdapter(
                          child: _buildHeader(
                            context,
                            state,
                          ),
                        ),

                        // SEARCH
                        SliverToBoxAdapter(
                          child: _buildSearch(context),
                        ),

                        // FILTERS
                        SliverToBoxAdapter(
                          child: _buildFilters(
                            context,
                            state.taxes,
                          ),
                        ),

                        // CONTENT
                        if (state.taxes.isEmpty &&
                            state.isLoading)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (state.errorMessage != null &&
                            state.taxes.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: _buildError(context),
                          )
                        else if (taxes.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: _buildEmpty(context),
                          )
                        else
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(
                              16,
                              8,
                              16,
                              100,
                            ),
                            sliver: SliverLayoutBuilder(
                              builder: (context, constraints) {
                                final width =
                                    constraints.crossAxisExtent;

                                final columns = width >= 1100
                                    ? 3
                                    : width >= 650
                                        ? 2
                                        : 1;

                                if (columns == 1) {
                                  return SliverList(
                                    delegate:
                                        SliverChildBuilderDelegate(
                                      (context, index) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          child: _TaxCard(
                                            tax: taxes[index],
                                            onEdit: () =>
                                                _editTax(taxes[index]),
                                            onDelete: () =>
                                                _deleteTax(taxes[index]),
                                            onToggle: (value) =>
                                                _toggleActive(
                                              taxes[index],
                                              value,
                                            ),
                                          ),
                                        );
                                      },
                                      childCount: taxes.length,
                                    ),
                                  );
                                }

                                return SliverGrid(
                                  delegate:
                                      SliverChildBuilderDelegate(
                                    (context, index) {
                                      return _TaxCard(
                                        tax: taxes[index],
                                        onEdit: () =>
                                            _editTax(taxes[index]),
                                        onDelete: () =>
                                            _deleteTax(taxes[index]),
                                        onToggle: (value) =>
                                            _toggleActive(
                                          taxes[index],
                                          value,
                                        ),
                                      );
                                    },
                                    childCount: taxes.length,
                                  ),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    mainAxisExtent: 215,
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),

        // ===============================================
        // ADD BUTTON
        // ===============================================

        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'taxes-add',
          onPressed: _addTax,
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'إضافة ضريبة',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================

  Widget _buildHeader(
    BuildContext context,
    TaxesState state,
  ) {
    final total = state.taxes.length;
    final active = state.taxes.where((e) => e.isActive).length;
    final inactive = total - active;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.secondary,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.17),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.percent_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'الضرائب والرسوم',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'إدارة نسب الضرائب المطبقة على المبيعات',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    _HeaderStat(
                      title: 'إجمالي الضرائب',
                      value: '$total',
                      icon: Icons.receipt_long_rounded,
                    ),
                    const SizedBox(width: 12),
                    _HeaderStat(
                      title: 'نشطة',
                      value: '$active',
                      icon: Icons.check_circle_outline,
                    ),
                    const SizedBox(width: 12),
                    _HeaderStat(
                      title: 'غير نشطة',
                      value: '$inactive',
                      icon: Icons.pause_circle_outline,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearch,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'ابحث عن اسم الضريبة أو الرمز...',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  onPressed: _clearSearch,
                  icon: const Icon(Icons.close_rounded),
                ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
      ),
    );
  }

  // =====================================================
  // FILTERS
  // =====================================================

  Widget _buildFilters(
    BuildContext context,
    List<Tax> taxes,
  ) {
    final filters = [
      ('all', 'الكل', taxes.length),
      (
        'active',
        'نشطة',
        taxes.where((e) => e.isActive).length,
      ),
      (
        'inactive',
        'غير نشطة',
        taxes.where((e) => !e.isActive).length,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filters.map((item) {
            final selected = _filter == item.$1;

            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: ChoiceChip(
                selected: selected,
                onSelected: (_) {
                  setState(() {
                    _filter = item.$1;
                  });
                },
                label: Text(
                  '${item.$2} (${item.$3})',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? Colors.white
                        : Theme.of(context)
                            .colorScheme
                            .onSurface,
                  ),
                ),
                selectedColor: AppColors.primary,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // =====================================================
  // EMPTY
  // =====================================================

  Widget _buildEmpty(BuildContext context) {
    final searching = _searchController.text.isNotEmpty ||
        _filter != 'all';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                searching
                    ? Icons.search_off_rounded
                    : Icons.percent_rounded,
                size: 46,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              searching
                  ? 'لا توجد نتائج'
                  : 'لا توجد ضرائب حتى الآن',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب تغيير عبارة البحث أو الفلتر'
                  : 'أضف أول ضريبة لتطبيقها على المبيعات',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            if (searching)
              OutlinedButton.icon(
                onPressed: () {
                  _clearSearch();
                  setState(() => _filter = 'all');
                },
                icon: const Icon(Icons.filter_alt_off_rounded),
                label: const Text('إزالة الفلاتر'),
              )
            else
              FilledButton.icon(
                onPressed: _addTax,
                icon: const Icon(Icons.add),
                label: const Text('إضافة ضريبة'),
              ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // ERROR
  // =====================================================

  Widget _buildError(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.red,
              size: 48,
            ),
            const SizedBox(height: 12),
            const Text('تعذر تحميل الضرائب'),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                context.read<TaxesBloc>().add(
                  const TaxEvent.watchAll(),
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

// =======================================================
// HEADER STAT
// =======================================================

class _HeaderStat extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _HeaderStat({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: Colors.white70,
              size: 19,
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 19,
              ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// TAX CARD
// =======================================================

class _TaxCard extends StatelessWidget {
  final Tax tax;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<bool> onToggle;

  const _TaxCard({
    required this.tax,
    required this.onEdit,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final rateText = tax.taxType == TaxType.percentage
        ? '${tax.rate.toStringAsFixed(2)}%'
        : '${tax.rate.toStringAsFixed(2)} د.ل';

    return Card(
      elevation: 0,
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.7),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.percent_rounded,
                    color: scheme.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        tax.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      if (tax.code != null &&
                          tax.code!.isNotEmpty)
                        Text(
                          tax.code!,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                _StatusBadge(active: tax.isActive),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  rateText,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    color: scheme.primary,
                  ),
                ),
                const Spacer(),
                if (tax.isDefault)
                  const _SmallTag(
                    label: 'افتراضية',
                    color: AppColors.accent,
                  ),
              ],
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _SmallTag(
                  label: tax.taxType == TaxType.percentage
                      ? 'نسبة مئوية'
                      : 'مبلغ ثابت',
                  color: scheme.secondary,
                ),
                if (tax.isInclusive)
                  const _SmallTag(
                    label: 'شاملة',
                    color: AppColors.secondary,
                  ),
                if (tax.isCompound)
                  const _SmallTag(
                    label: 'مركبة',
                    color: AppColors.accentDark,
                  ),
              ],
            ),

            const Spacer(),

            Divider(
              color: scheme.outlineVariant.withValues(alpha: 0.6),
            ),

            Row(
              children: [
                const Text(
                  'تفعيل الضريبة',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Switch.adaptive(
                  value: tax.isActive,
                  onChanged: onToggle,
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'تعديل',
                  onPressed: onEdit,
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: AppColors.primary,
                  ),
                ),
                IconButton(
                  tooltip: 'حذف',
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// STATUS BADGE
// =======================================================

class _StatusBadge extends StatelessWidget {
  final bool active;

  const _StatusBadge({
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.primary : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'نشطة' : 'متوقفة',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// =======================================================
// SMALL TAG
// =======================================================

class _SmallTag extends StatelessWidget {
  final String label;
  final Color color;

  const _SmallTag({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// =======================================================
// TAX FORM DIALOG
// =======================================================

class _TaxFormDialog extends StatefulWidget {
  final Tax? tax;

  const _TaxFormDialog({
    this.tax,
  });

  @override
  State<_TaxFormDialog> createState() => _TaxFormDialogState();
}

class _TaxFormDialogState extends State<_TaxFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _rateController;
  late final TextEditingController _descriptionController;

  TaxType _taxType = TaxType.percentage;

  bool _isInclusive = false;
  bool _isCompound = false;
  bool _isDefault = false;
  bool _isActive = true;

  bool get _isEditing => widget.tax != null;

  @override
  void initState() {
    super.initState();

    final tax = widget.tax;

    _nameController = TextEditingController(
      text: tax?.name ?? '',
    );

    _codeController = TextEditingController(
      text: tax?.code ?? '',
    );

    _rateController = TextEditingController(
      text: tax?.rate.toString() ?? '',
    );

    _descriptionController = TextEditingController(
      text: tax?.description ?? '',
    );

    if (tax != null) {
      _taxType = tax.taxType;
      _isInclusive = tax.isInclusive;
      _isCompound = tax.isCompound;
      _isDefault = tax.isDefault;
      _isActive = tax.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _rateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // =====================================================
  // SAVE
  // =====================================================

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final rate = double.parse(
      _rateController.text.trim(),
    );

    final now = DateTime.now();
    final oldTax = widget.tax;

    final tax = Tax(
      id: oldTax?.id ?? 0,
      name: _nameController.text.trim(),
      code: _codeController.text.trim().isEmpty
          ? null
          : _codeController.text.trim(),
      taxType: _taxType,
      rate: rate,
      isInclusive: _isInclusive,
      isCompound: _isCompound,
      isDefault: _isDefault,
      isActive: _isActive,
      description:
          _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
      createdAt: oldTax?.createdAt ?? now,
      updatedAt: _isEditing ? now : null,
    );

    Navigator.of(context).pop(tax);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        contentPadding: const EdgeInsets.fromLTRB(
          20,
          12,
          20,
          8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(
              _isEditing
                  ? Icons.edit_rounded
                  : Icons.add_circle_outline_rounded,
              color: AppColors.primary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _isEditing
                    ? 'تعديل الضريبة'
                    : 'إضافة ضريبة جديدة',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: width > 600 ? 500 : width,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // NAME

                  _field(
                    controller: _nameController,
                    label: 'اسم الضريبة',
                    hint: 'مثال: ضريبة القيمة المضافة',
                    icon: Icons.label_outline_rounded,
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'يرجى إدخال اسم الضريبة';
                      }
                      if (value.trim().length > 100) {
                        return 'الاسم طويل جداً';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  // CODE

                  _field(
                    controller: _codeController,
                    label: 'رمز الضريبة (اختياري)',
                    hint: 'مثال: VAT',
                    icon: Icons.qr_code_rounded,
                  ),

                  const SizedBox(height: 12),

                  // TAX TYPE

                  DropdownButtonFormField<TaxType>(
                    // ignore: deprecated_member_use
                    value: _taxType,
                    decoration: const InputDecoration(
                      labelText: 'نوع الضريبة',
                      prefixIcon: Icon(
                        Icons.category_outlined,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: TaxType.percentage,
                        child: Text('نسبة مئوية (%)'),
                      ),
                      DropdownMenuItem(
                        value: TaxType.fixed,
                        child: Text('مبلغ ثابت (د.ل)'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _taxType = value);
                      }
                    },
                  ),

                  const SizedBox(height: 12),

                  // RATE

                  _field(
                    controller: _rateController,
                    label: _taxType == TaxType.percentage
                        ? 'نسبة الضريبة (%)'
                        : 'قيمة الضريبة (د.ل)',
                    hint: '0.00',
                    icon: Icons.percent_rounded,
                    keyboardType:
                        const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'يرجى إدخال قيمة الضريبة';
                      }

                      final rate = double.tryParse(
                        value.trim(),
                      );

                      if (rate == null ||
                          !rate.isFinite ||
                          rate < 0) {
                        return 'أدخل قيمة رقمية صحيحة';
                      }

                      if (_taxType == TaxType.percentage &&
                          rate > 100) {
                        return 'النسبة يجب ألا تتجاوز 100%';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  // DESCRIPTION

                  _field(
                    controller: _descriptionController,
                    label: 'الوصف (اختياري)',
                    hint: 'وصف مختصر للضريبة',
                    icon: Icons.notes_rounded,
                    maxLines: 2,
                  ),

                  const SizedBox(height: 12),

                  _optionTile(
                    title: 'الضريبة شاملة',
                    subtitle:
                        'السعر المدخل يتضمن قيمة الضريبة',
                    value: _isInclusive,
                    onChanged: (value) {
                      setState(() => _isInclusive = value);
                    },
                    icon: Icons.price_check_rounded,
                  ),

                  _optionTile(
                    title: 'ضريبة مركبة',
                    subtitle:
                        'تُحسب فوق ضرائب سابقة',
                    value: _isCompound,
                    onChanged: (value) {
                      setState(() => _isCompound = value);
                    },
                    icon: Icons.layers_outlined,
                  ),

                  _optionTile(
                    title: 'ضريبة افتراضية',
                    subtitle:
                        'تُستخدم كضريبة افتراضية للمبيعات',
                    value: _isDefault,
                    onChanged: (value) {
                      setState(() => _isDefault = value);
                    },
                    icon: Icons.star_outline_rounded,
                  ),

                  _optionTile(
                    title: 'تفعيل الضريبة',
                    subtitle:
                        'السماح باستخدام الضريبة في المبيعات',
                    value: _isActive,
                    onChanged: (value) {
                      setState(() => _isActive = value);
                    },
                    icon: Icons.toggle_on_outlined,
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save_rounded),
            label: Text(
              _isEditing ? 'حفظ التعديلات' : 'إضافة الضريبة',
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TEXT FIELD
  // =====================================================

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // =====================================================
  // OPTION TILE
  // =====================================================

  Widget _optionTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 4,
      ),
      secondary: Icon(
        icon,
        color: AppColors.primary,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13,
          fontFamily: 'Cairo',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 11,
          fontFamily: 'Cairo',
        ),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
