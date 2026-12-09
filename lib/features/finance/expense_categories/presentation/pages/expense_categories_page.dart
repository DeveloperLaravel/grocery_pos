import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/expense_categories_bloc.dart';
import '../bloc/expense_categories_event.dart';
import '../bloc/expense_categories_state.dart';

import '../../domain/entities/expense_category.dart';

class ExpenseCategoriesPage extends StatelessWidget {
  const ExpenseCategoriesPage({super.key});

  static const Color primary = Color(0xFF087F5B);
  static const Color gold = Color(0xFFD6A84F);
  static const Color background = Color(0xFFF5F8F6);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: BlocConsumer<ExpenseCategoriesBloc,
            ExpenseCategoriesState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              _showMessage(
                context,
                state.errorMessage!,
                isError: true,
              );

              context.read<ExpenseCategoriesBloc>().add(
                    const ExpenseCategoriesEvent.clearMessage(),
                  );
            }

            if (state.successMessage != null) {
              _showMessage(
                context,
                state.successMessage!,
              );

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
                    child: state.isLoading &&
                            state.categories.isEmpty
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: primary,
                            ),
                          )
                        : RefreshIndicator(
                            color: primary,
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
                                      _buildStatistics(state),
                                      const SizedBox(height: 20),
                                      _buildSearch(context),
                                      const SizedBox(height: 16),
                                      _buildSectionTitle(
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
                                    child: _buildEmpty(),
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
                                          padding:
                                              const EdgeInsets.only(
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
                                              _confirmDelete(
                                                context,
                                                category,
                                              );
                                            },
                                            onToggle: () {
                                              _toggleStatus(
                                                context,
                                                category,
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
                  ),
                ],
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
            heroTag: 'expense-categories-add',
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 3,
          onPressed: () {
            context.push('/expense-categories/add');
          },
          icon: const Icon(Icons.add),
          label: const Text(
            'إضافة تصنيف',
            style: TextStyle(fontFamily: 'Cairo'),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFE8EFEB)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.account_tree_outlined,
              color: primary,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تصنيفات المصروفات',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF173B32),
                  ),
                ),
                Text(
                  'إدارة وتنظيم بنود المصروفات',
                  style: TextStyle(
                    fontFamily: 'Cairo',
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

  Widget _buildStatistics(ExpenseCategoriesState state) {
    final total = state.categories.length;
    final active =
        state.categories.where((e) => e.isActive).length;
    final inactive = total - active;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'الإجمالي',
            value: total.toString(),
            icon: Icons.category_outlined,
            color: primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            title: 'نشط',
            value: active.toString(),
            icon: Icons.check_circle_outline,
            color: const Color(0xFF21966E),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            title: 'غير نشط',
            value: inactive.toString(),
            icon: Icons.pause_circle_outline,
            color: Colors.orange,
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
        hintStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 13,
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: primary,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE3EBE6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE3EBE6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primary),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          radius: 12,
          backgroundColor: primary.withValues(alpha: 0.1),
          child: Text(
            count.toString(),
            style: const TextStyle(
              color: primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category_outlined,
              size: 65,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 12),
            const Text(
              'لا توجد تصنيفات',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'ابدأ بإضافة تصنيف مصروف جديد',
              style: TextStyle(
                fontFamily: 'Cairo',
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleStatus(
    BuildContext context,
    ExpenseCategory category,
  ) {
    final bloc = context.read<ExpenseCategoriesBloc>();

    if (category.isActive) {
      bloc.add(
        ExpenseCategoriesEvent.deactivate(category.id),
      );
    } else {
      bloc.add(
        ExpenseCategoriesEvent.activate(category.id),
      );
    }
  }

  void _confirmDelete(
    BuildContext context,
    ExpenseCategory category,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'حذف التصنيف',
            style: TextStyle(fontFamily: 'Cairo'),
          ),
          content: Text(
            'هل تريد حذف التصنيف "${category.name}"؟',
            style: const TextStyle(fontFamily: 'Cairo'),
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
                context.read<ExpenseCategoriesBloc>().add(
                      ExpenseCategoriesEvent.delete(category.id),
                    );
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'حذف',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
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
          content: Text(
            message,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          backgroundColor: isError ? Colors.red : primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}

// =====================================================
// STAT CARD
// =====================================================

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE8EFEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 21),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// CATEGORY CARD
// =====================================================

class _CategoryCard extends StatelessWidget {
  final ExpenseCategory category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggle;

  const _CategoryCard({
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = category.isActive
        ? const Color(0xFF21966E)
        : Colors.grey;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE8EFEB),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _parseColor(category.color)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  _iconFromName(category.icon),
                  color: _parseColor(category.color),
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF173B32),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      category.code,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: activeColor,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          category.isActive ? 'نشط' : 'غير نشط',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            color: activeColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'الإجراءات',
                onSelected: (value) {
                  switch (value) {
                    case 'details':
                      onTap();
                      break;
                    case 'edit':
                      onEdit();
                      break;
                    case 'toggle':
                      onToggle();
                      break;
                    case 'delete':
                      onDelete();
                      break;
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'details',
                    child: Text('التفاصيل'),
                  ),
                  const PopupMenuItem(
                    value: 'edit',
                    child: Text('تعديل'),
                  ),
                  PopupMenuItem(
                    value: 'toggle',
                    child: Text(
                      category.isActive ? 'تعطيل' : 'تفعيل',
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
                child: const Padding(
                  padding: EdgeInsets.all(5),
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.grey,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_left,
                color: Colors.grey,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Color _parseColor(String? value) {
  if (value == null || value.isEmpty) {
    return const Color(0xFF087F5B);
  }

  try {
    final hex = value.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  } catch (_) {
    return const Color(0xFF087F5B);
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
