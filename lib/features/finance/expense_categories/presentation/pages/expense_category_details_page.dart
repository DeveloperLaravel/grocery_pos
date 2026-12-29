import '../../../../../app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/expense_category.dart';

import '../bloc/expense_categories_bloc.dart';
import '../bloc/expense_categories_event.dart';
import '../bloc/expense_categories_state.dart';

part '../widgets/category_details_widgets.dart';

class ExpenseCategoryDetailsPage extends StatefulWidget {
  final int categoryId;

  const ExpenseCategoryDetailsPage({super.key, required this.categoryId});

  @override
  State<ExpenseCategoryDetailsPage> createState() =>
      _ExpenseCategoryDetailsPageState();
}

class _ExpenseCategoryDetailsPageState
    extends State<ExpenseCategoryDetailsPage> {
  @override
  void initState() {
    super.initState();

    context.read<ExpenseCategoriesBloc>().add(
      ExpenseCategoriesEvent.loadDetails(widget.categoryId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          elevation: 0,
          title: const Text(
            'تفاصيل التصنيف',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<ExpenseCategoriesBloc>().add(
                  ExpenseCategoriesEvent.loadDetails(widget.categoryId),
                );
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: BlocConsumer<ExpenseCategoriesBloc, ExpenseCategoriesState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              _showMessage(state.errorMessage!, isError: true);

              context.read<ExpenseCategoriesBloc>().add(
                const ExpenseCategoriesEvent.clearMessage(),
              );
            }

            if (state.successMessage != null) {
              _showMessage(state.successMessage!);

              context.read<ExpenseCategoriesBloc>().add(
                const ExpenseCategoriesEvent.clearMessage(),
              );

              if (state.selectedCategory == null) {
                context.pop();
              } else {
                context.read<ExpenseCategoriesBloc>().add(
                  ExpenseCategoriesEvent.loadDetails(
                    state.selectedCategory!.id,
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            if (state.isLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                ),
              );
            }

            final category = state.selectedCategory;

            if (category == null) {
              return _buildNotFound();
            }

            return RefreshIndicator(
              color: Theme.of(context).colorScheme.primary,
              onRefresh: () async {
                context.read<ExpenseCategoriesBloc>().add(
                  ExpenseCategoriesEvent.loadDetails(widget.categoryId),
                );
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildCategoryHeader(category),
                        const SizedBox(height: 18),
                        _buildActions(category),
                        const SizedBox(height: 18),
                        _buildInformation(category),
                        const SizedBox(height: 18),
                        _buildDates(category),
                        const SizedBox(height: 18),
                        _buildChildren(state.children),
                        const SizedBox(height: 35),
                      ]),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryHeader(ExpenseCategory category) {
    final color = _parseColor(category.color);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Icon(
              _iconFromName(category.icon),
              color: Theme.of(context).colorScheme.onPrimary,
              size: 37,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            category.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category.code,
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.82),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _statusBadge(category.isActive),
              const SizedBox(width: 9),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onPrimary.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.onPrimary.withValues(alpha: 0.24),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'لون التصنيف',
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: active
            ? Theme.of(context).colorScheme.secondaryContainer
            : Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            active ? Icons.check_circle : Icons.pause_circle,
            size: 14,
            color: active
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 5),
          Text(
            active ? 'نشط' : 'غير نشط',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: active
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(ExpenseCategory category) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'الإجراءات',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  title: 'تعديل',
                  icon: Icons.edit_outlined,
                  color: Theme.of(context).colorScheme.primary,
                  onTap: () async {
                    final changed = await context.push<bool>(
                      '/expense-categories/${category.id}/edit',
                      extra: category,
                    );

                    if (!mounted) return;

                    if (changed == true) {
                      context.read<ExpenseCategoriesBloc>().add(
                        ExpenseCategoriesEvent.loadDetails(category.id),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ActionButton(
                  title: category.isActive ? 'تعطيل' : 'تفعيل',
                  icon: category.isActive
                      ? Icons.pause_circle_outline
                      : Icons.check_circle_outline,
                  color: AppColors.warning,
                  onTap: () {
                    final bloc = context.read<ExpenseCategoriesBloc>();

                    bloc.add(
                      category.isActive
                          ? ExpenseCategoriesEvent.deactivate(category.id)
                          : ExpenseCategoriesEvent.activate(category.id),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ActionButton(
                  title: 'حذف',
                  icon: Icons.delete_outline,
                  color: Theme.of(context).colorScheme.error,
                  onTap: () => _confirmDelete(category),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInformation(ExpenseCategory category) {
    return _SectionCard(
      title: 'المعلومات الأساسية',
      icon: Icons.info_outline,
      children: [
        _InfoRow(
          title: 'اسم التصنيف',
          value: category.name,
          icon: Icons.category_outlined,
        ),
        _InfoRow(title: 'الكود', value: category.code, icon: Icons.qr_code),
        _InfoRow(
          title: 'التصنيف الأب',
          value: _parentName(category.parentId),
          icon: Icons.folder_outlined,
        ),
        _InfoRow(
          title: 'الوصف',
          value: category.description?.isNotEmpty == true
              ? category.description!
              : 'لا يوجد وصف',
          icon: Icons.description_outlined,
        ),
        _InfoRow(
          title: 'ترتيب العرض',
          value: category.sortOrder.toString(),
          icon: Icons.sort,
        ),
      ],
    );
  }

  String _parentName(int? parentId) {
    if (parentId == null) return 'تصنيف رئيسي';

    final categories = context.read<ExpenseCategoriesBloc>().state.categories;

    for (final item in categories) {
      if (item.id == parentId) return item.name;
    }

    return 'رقم التصنيف الأب: $parentId';
  }

  Widget _buildDates(ExpenseCategory category) {
    return _SectionCard(
      title: 'معلومات النظام',
      icon: Icons.history,
      children: [
        _InfoRow(
          title: 'تاريخ الإنشاء',
          value: _formatDate(category.createdAt),
          icon: Icons.calendar_today_outlined,
        ),
        _InfoRow(
          title: 'آخر تحديث',
          value: category.updatedAt != null
              ? _formatDate(category.updatedAt!)
              : 'لم يتم التعديل',
          icon: Icons.update,
        ),
      ],
    );
  }

  Widget _buildChildren(List<ExpenseCategory> children) {
    return _SectionCard(
      title: 'التصنيفات الفرعية',
      icon: Icons.account_tree_outlined,
      trailing: Text(
        children.length.toString(),
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: [
        if (children.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Center(
              child: Text(
                'لا توجد تصنيفات فرعية',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          ...children.map(
            (child) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  _iconFromName(child.icon),
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              title: Text(
                child.name,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(child.code, style: const TextStyle(fontSize: 11)),
              trailing: Icon(
                child.isActive ? Icons.check_circle : Icons.pause_circle,
                size: 19,
                color: child.isActive
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              onTap: () {
                context.push('/expense-categories/${child.id}');
              },
            ),
          ),
      ],
    );
  }

  Widget _buildNotFound() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            color: Theme.of(context).colorScheme.outline,
            size: 60,
          ),
          const SizedBox(height: 12),
          const Text(
            'التصنيف غير موجود',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => context.pop(),
            child: const Text('رجوع'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(ExpenseCategory category) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('تأكيد الحذف', style: TextStyle()),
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
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');

    return '$d/$m/${date.year}';
  }

  Color _parseColor(String? value) {
    if (value == null || value.isEmpty) {
      return Theme.of(context).colorScheme.primary;
    }

    try {
      return Color(int.parse('FF${value.replaceAll('#', '')}', radix: 16));
    } catch (_) {
      return Theme.of(context).colorScheme.primary;
    }
  }

  IconData _iconFromName(String? name) {
    switch (name) {
      case 'restaurant':
        return Icons.restaurant;
      case 'local_gas_station':
        return Icons.local_gas_station;
      case 'shopping_cart':
        return Icons.shopping_cart;
      case 'electric_bolt':
        return Icons.electric_bolt;
      case 'home':
        return Icons.home;
      case 'directions_car':
        return Icons.directions_car;
      case 'medical_services':
        return Icons.medical_services;
      default:
        return Icons.category_outlined;
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle()),
        backgroundColor: isError
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

// =====================================================
// SECTION CARD
// =====================================================
