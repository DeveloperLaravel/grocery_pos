import '../../../../../app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/expense_categories_bloc.dart';
import '../bloc/expense_categories_event.dart';
import '../bloc/expense_categories_state.dart';

import '../../domain/entities/expense_category.dart';

part '../widgets/category_cards.dart';

class ExpenseCategoriesPage extends StatelessWidget {
  const ExpenseCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: BlocConsumer<ExpenseCategoriesBloc, ExpenseCategoriesState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              _showMessage(context, state.errorMessage!, isError: true);

              context.read<ExpenseCategoriesBloc>().add(
                const ExpenseCategoriesEvent.clearMessage(),
              );
            }

            if (state.successMessage != null) {
              _showMessage(context, state.successMessage!);

              context.read<ExpenseCategoriesBloc>().add(
                const ExpenseCategoriesEvent.clearMessage(),
              );
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: state.isLoading && state.categories.isEmpty
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          )
                        : RefreshIndicator(
                            color: Theme.of(context).colorScheme.primary,
                            onRefresh: () async {
                              context.read<ExpenseCategoriesBloc>().add(
                                const ExpenseCategoriesEvent.started(),
                              );
                            },
                            child: CustomScrollView(
                              slivers: [
                                SliverPadding(
                                  padding: const EdgeInsets.all(16),
                                  sliver: SliverList(
                                    delegate: SliverChildListDelegate([
                                      _buildStatistics(context, state),
                                      const SizedBox(height: 20),
                                      _buildSearch(context),
                                      const SizedBox(height: 16),
                                      _buildSectionTitle(
                                        context,
                                        'قائمة التصنيفات',
                                        state.categories.length,
                                      ),
                                      const SizedBox(height: 12),
                                    ]),
                                  ),
                                ),
                                if (state.categories.isEmpty)
                                  SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: _buildEmpty(context),
                                  )
                                else
                                  SliverPadding(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      0,
                                      16,
                                      24,
                                    ),
                                    sliver: SliverList.builder(
                                      itemCount: state.categories.length,
                                      itemBuilder: (context, index) {
                                        final category =
                                            state.categories[index];

                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          child: _CategoryCard(
                                            category: category,
                                            onTap: () {
                                              context.push(
                                                '/expense-categories/${category.id}',
                                              );
                                            },
                                            onEdit: () {
                                              context.push(
                                                '/expense-categories/${category.id}/edit',
                                                extra: category,
                                              );
                                            },
                                            onDelete: () {
                                              _confirmDelete(context, category);
                                            },
                                            onToggle: () {
                                              _toggleStatus(context, category);
                                            },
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
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'expense-categories-add',
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          elevation: 3,
          onPressed: () {
            context.push('/expense-categories/add');
          },
          icon: const Icon(Icons.add),
          label: const Text('إضافة تصنيف', style: TextStyle()),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.account_tree_outlined,
              color: Theme.of(context).colorScheme.primary,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تصنيفات المصروفات',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  'إدارة وتنظيم بنود المصروفات',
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
              context.read<ExpenseCategoriesBloc>().add(
                const ExpenseCategoriesEvent.started(),
              );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, ExpenseCategoriesState state) {
    final total = state.categories.length;
    final active = state.activeCount;
    final inactive = state.inactiveCount;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'الإجمالي',
            value: total.toString(),
            icon: Icons.category_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            title: 'نشط',
            value: active.toString(),
            icon: Icons.check_circle_outline,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            title: 'غير نشط',
            value: inactive.toString(),
            icon: Icons.pause_circle_outline,
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }

  Widget _buildSearch(BuildContext context) {
    return TextField(
      textDirection: TextDirection.rtl,
      onChanged: (value) {
        context.read<ExpenseCategoriesBloc>().add(
          ExpenseCategoriesEvent.searchChanged(value),
        );
      },
      decoration: InputDecoration(
        hintText: 'ابحث باسم التصنيف أو الكود...',
        hintStyle: const TextStyle(fontSize: 13),
        prefixIcon: Icon(
          Icons.search,
          color: Theme.of(context).colorScheme.primary,
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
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
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          radius: 12,
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.1),
          child: Text(
            count.toString(),
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category_outlined,
              size: 65,
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            const SizedBox(height: 12),
            const Text(
              'لا توجد تصنيفات',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 5),
            Text(
              'ابدأ بإضافة تصنيف مصروف جديد',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleStatus(BuildContext context, ExpenseCategory category) {
    final bloc = context.read<ExpenseCategoriesBloc>();

    if (category.isActive) {
      bloc.add(ExpenseCategoriesEvent.deactivate(category.id));
    } else {
      bloc.add(ExpenseCategoriesEvent.activate(category.id));
    }
  }

  void _confirmDelete(BuildContext context, ExpenseCategory category) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف التصنيف', style: TextStyle()),
          content: Text(
            'هل تريد حذف التصنيف "${category.name}"؟',
            style: const TextStyle(),
          ),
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
                context.read<ExpenseCategoriesBloc>().add(
                  ExpenseCategoriesEvent.delete(category.id),
                );
                Navigator.pop(dialogContext);
              },
              child: const Text('حذف', style: TextStyle()),
            ),
          ],
        );
      },
    );
  }

  void _showMessage(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle()),
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}

// =====================================================
// STAT CARD
// =====================================================
