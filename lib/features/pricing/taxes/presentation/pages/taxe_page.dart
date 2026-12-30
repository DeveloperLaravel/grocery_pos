import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';

import '../../domain/entities/tax.dart';
import '../bloc/taxes_bloc.dart';
import '../bloc/taxes_event.dart';
import '../bloc/taxes_state.dart';

import '../../domain/usecases/tax_rules.dart';
part '../widgets/tax_form.dart';
part '../widgets/tax_cards.dart';

class TaxesPage extends StatelessWidget {
  const TaxesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaxesBloc>()..add(const TaxEvent.watchAll()),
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
  final TextEditingController _searchController = TextEditingController();

  String _filter = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // =====================================================
  // FILTER
  // =====================================================

  List<Tax> _filteredTaxes(List<Tax> taxes) =>
      TaxRules.filter(taxes, _searchController.text, _filter);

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

    context.read<TaxesBloc>().add(TaxEvent.create(tax));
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

    context.read<TaxesBloc>().add(TaxEvent.update(id: tax.id, tax: updatedTax));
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
          content: Text('هل أنت متأكد من حذف ضريبة "${tax.name}"؟'),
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

    if (!mounted || confirmed != true) return;

    context.read<TaxesBloc>().add(TaxEvent.delete(tax.id));
  }

  // =====================================================
  // TOGGLE ACTIVE
  // =====================================================

  void _toggleActive(Tax tax, bool value) {
    context.read<TaxesBloc>().add(
      TaxEvent.setActive(id: tax.id, active: value),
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
            style: TextStyle(fontWeight: FontWeight.w800, fontFamily: 'Cairo'),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<TaxesBloc>().add(const TaxEvent.loadAll());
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
            final message = state.successMessage ?? state.errorMessage;

            if (message == null || message.isEmpty) return;

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: state.errorMessage != null
                      ? Theme.of(context).colorScheme.error
                      : Theme.of(context).colorScheme.primary,
                ),
              );

            context.read<TaxesBloc>().add(const TaxEvent.clearMessages());
          },
          builder: (context, state) {
            final taxes = _filteredTaxes(state.taxes);

            return Column(
              children: [
                if (state.isLoading)
                  const LinearProgressIndicator(minHeight: 2),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<TaxesBloc>().add(const TaxEvent.loadAll());
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        // HEADER
                        SliverToBoxAdapter(child: _buildHeader(context, state)),

                        // SEARCH
                        SliverToBoxAdapter(child: _buildSearch(context)),

                        // FILTERS
                        SliverToBoxAdapter(
                          child: _buildFilters(context, state.taxes),
                        ),

                        // CONTENT
                        if (state.taxes.isEmpty && state.isLoading)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(child: CircularProgressIndicator()),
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
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                            sliver: SliverLayoutBuilder(
                              builder: (context, constraints) {
                                final width = constraints.crossAxisExtent;

                                final columns = width >= 1100
                                    ? 3
                                    : width >= 650
                                    ? 2
                                    : 1;

                                if (columns == 1) {
                                  return SliverList(
                                    delegate: SliverChildBuilderDelegate((
                                      context,
                                      index,
                                    ) {
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 12,
                                        ),
                                        child: _TaxCard(
                                          tax: taxes[index],
                                          onEdit: () => _editTax(taxes[index]),
                                          onDelete: () =>
                                              _deleteTax(taxes[index]),
                                          onToggle: (value) => _toggleActive(
                                            taxes[index],
                                            value,
                                          ),
                                        ),
                                      );
                                    }, childCount: taxes.length),
                                  );
                                }

                                return SliverGrid(
                                  delegate: SliverChildBuilderDelegate((
                                    context,
                                    index,
                                  ) {
                                    return _TaxCard(
                                      tax: taxes[index],
                                      onEdit: () => _editTax(taxes[index]),
                                      onDelete: () => _deleteTax(taxes[index]),
                                      onToggle: (value) =>
                                          _toggleActive(taxes[index], value),
                                    );
                                  }, childCount: taxes.length),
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
            style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================

  Widget _buildHeader(BuildContext context, TaxesState state) {
    final total = state.taxes.length;
    final (active, inactive) = TaxRules.totals(state.taxes);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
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
                        color: Theme.of(
                          context,
                        ).colorScheme.onPrimary.withValues(alpha: 0.17),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.percent_rounded,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'الضرائب والرسوم',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'إدارة نسب الضرائب المطبقة على المبيعات',
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onPrimary.withValues(alpha: 0.8),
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

  Widget _buildFilters(BuildContext context, List<Tax> taxes) {
    final summary = TaxRules.totals(taxes);
    final filters = [
      ('all', 'الكل', taxes.length),
      ('active', 'نشطة', summary.$1),
      ('inactive', 'غير نشطة', summary.$2),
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
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                selectedColor: Theme.of(context).colorScheme.primary,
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
    final searching = _searchController.text.isNotEmpty || _filter != 'all';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                searching ? Icons.search_off_rounded : Icons.percent_rounded,
                size: 46,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              searching ? 'لا توجد نتائج' : 'لا توجد ضرائب حتى الآن',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب تغيير عبارة البحث أو الفلتر'
                  : 'أضف أول ضريبة لتطبيقها على المبيعات',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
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
            Icon(
              Icons.error_outline_rounded,
              color: Theme.of(context).colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: 12),
            const Text('تعذر تحميل الضرائب'),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                context.read<TaxesBloc>().add(const TaxEvent.watchAll());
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
