import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/category.dart';
import '../bloc/category_bloc.dart';
import '../bloc/category_event.dart';
import '../bloc/category_state.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _CategoryView();
  }
}

class _CategoryView extends StatefulWidget {
  const _CategoryView();

  @override
  State<_CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<_CategoryView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final bloc = context.read<CategoryBloc>();
    bloc
      ..add(const CategoryEvent.watchRequested())
      ..add(const CategoryEvent.loadRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<CategoryBloc, CategoryState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;

        if (message == null || message.isEmpty) return;

        final isError = state.errorMessage != null;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(
                    isError
                        ? Icons.error_outline_rounded
                        : Icons.check_circle_outline_rounded,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(message)),
                ],
              ),
              backgroundColor: isError ? colors.error : const Color(0xFF159B68),
            ),
          );

        context.read<CategoryBloc>().add(
              const CategoryEvent.clearMessages(),
            );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('إدارة التصنيفات'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () {
                  context.read<CategoryBloc>().add(
                        const CategoryEvent.loadRequested(),
                      );
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(context, state),
                _buildSearch(context),
                Expanded(
                  child: _buildContent(context, state),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: 'categories-add',
            onPressed: state.isSaving ? null : () => _openCategoryForm(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة تصنيف'),
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  // Header and statistics
  // -----------------------------------------------------

  Widget _buildHeader(BuildContext context, CategoryState state) {
    final colors = Theme.of(context).colorScheme;

    final rootCount =
        state.categories.where((category) => category.parentId == null).length;

    final childCount =
        state.categories.where((category) => category.parentId != null).length;

    final activeCount =
        state.categories.where((category) => category.isActive).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'نظّم منتجات متجرك في تصنيفات واضحة',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 850
                  ? 3
                  : constraints.maxWidth >= 500
                      ? 3
                      : 1;

              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: columns == 1 ? 4.2 : 2.1,
                children: [
                  _StatCard(
                    title: 'إجمالي التصنيفات',
                    value: state.categories.length.toString(),
                    icon: Icons.category_rounded,
                    color: colors.primary,
                  ),
                  _StatCard(
                    title: 'التصنيفات الرئيسية',
                    value: rootCount.toString(),
                    icon: Icons.account_tree_rounded,
                    color: colors.secondary,
                  ),
                  _StatCard(
                    title: 'التصنيفات الفرعية',
                    value: childCount.toString(),
                    icon: Icons.subdirectory_arrow_right_rounded,
                    color: colors.tertiary,
                    subtitle: '$activeCount تصنيف نشط',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // -----------------------------------------------------
  // Search
  // -----------------------------------------------------

  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          context.read<CategoryBloc>().add(
                CategoryEvent.searchChanged(query: value),
              );
        },
        decoration: InputDecoration(
          hintText: 'ابحث عن تصنيف بالاسم أو الوصف...',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchController,
            builder: (context, value, child) {
              if (value.text.isEmpty) {
                return const SizedBox.shrink();
              }

              return IconButton(
                tooltip: 'مسح البحث',
                onPressed: () {
                  _searchController.clear();
                  context.read<CategoryBloc>().add(
                        const CategoryEvent.searchChanged(query: ''),
                      );
                },
                icon: const Icon(Icons.close_rounded),
              );
            },
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // Content
  // -----------------------------------------------------

  Widget _buildContent(BuildContext context, CategoryState state) {
    if (state.isLoading && state.categories.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.errorMessage != null && state.categories.isEmpty) {
      return _ErrorView(
        message: state.errorMessage!,
        onRetry: () {
          context.read<CategoryBloc>().add(
                const CategoryEvent.loadRequested(),
              );
        },
      );
    }

    final categories = state.filteredCategories;

    if (categories.isEmpty) {
      return _EmptyCategoriesView(
        searching: state.searchQuery.trim().isNotEmpty,
        onAdd: () => _openCategoryForm(context),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1200
            ? 3
            : constraints.maxWidth >= 750
                ? 2
                : 1;

        return RefreshIndicator(
          onRefresh: () async {
            context.read<CategoryBloc>().add(
                  const CategoryEvent.loadRequested(),
                );
          },
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
            physics: const AlwaysScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 178,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return _CategoryCard(
                category: category,
                parentName: _getParentName(
                  category.parentId,
                  state.categories,
                ),
                onEdit: () => _openCategoryForm(
                  context,
                  category: category,
                ),
                onDelete: () => _confirmDelete(
                  context,
                  category,
                ),
              );
            },
          ),
        );
      },
    );
  }

  String? _getParentName(int? parentId, List<Category> categories) {
    if (parentId == null) return null;

    for (final category in categories) {
      if (category.id == parentId) return category.name;
    }

    return null;
  }

  // -----------------------------------------------------
  // Add / Edit dialog
  // -----------------------------------------------------

  Future<void> _openCategoryForm(
    BuildContext context, {
    Category? category,
  }) async {
    final bloc = context.read<CategoryBloc>();
    final categories = bloc.state.categories;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return _CategoryFormDialog(
          category: category,
          categories: categories,
          onSave: (model) {
            if (category == null) {
              bloc.add(CategoryEvent.createRequested(category: model));
            } else {
              bloc.add(CategoryEvent.updateRequested(category: model));
            }
          },
        );
      },
    );
  }

  // -----------------------------------------------------
  // Delete confirmation
  // -----------------------------------------------------

  Future<void> _confirmDelete(
    BuildContext context,
    Category category,
  ) async {
    final colors = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: Icon(
            Icons.delete_outline_rounded,
            color: colors.error,
            size: 34,
          ),
          title: const Text('حذف التصنيف'),
          content: Text(
            'هل أنت متأكد من حذف تصنيف "${category.name}"؟\n'
            'لا يمكن التراجع عن هذه العملية.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      context.read<CategoryBloc>().add(
            CategoryEvent.deleteRequested(id: category.id),
          );
    }
  }
}

// =======================================================
// Statistics card
// =======================================================

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// Category card
// =======================================================

class _CategoryCard extends StatelessWidget {
  final Category category;
  final String? parentName;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CategoryCard({
    required this.category,
    required this.parentName,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isActive = category.isActive;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    category.parentId == null
                        ? Icons.category_rounded
                        : Icons.subdirectory_arrow_right_rounded,
                    color: colors.primary,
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
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        category.parentId == null
                            ? 'تصنيف رئيسي'
                            : 'فرعي من: ${parentName ?? 'غير معروف'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'خيارات التصنيف',
                  onSelected: (value) {
                    if (value == 'edit') onEdit();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        dense: true,
                        leading: Icon(Icons.edit_outlined),
                        title: Text('تعديل'),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: ListTile(
                        dense: true,
                        leading: Icon(Icons.delete_outline_rounded),
                        title: Text('حذف'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            if (category.description?.trim().isNotEmpty == true)
              Text(
                category.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              )
            else
              Text(
                'لا يوجد وصف لهذا التصنيف',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFF159B68).withValues(alpha: 0.12)
                        : colors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isActive ? 'نشط' : 'غير نشط',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isActive
                          ? const Color(0xFF159B68)
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'الترتيب: ${category.sortOrder}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(width: 10),
                Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                TextButton(
                  onPressed: onEdit,
                  child: const Text('تعديل'),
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
// Category form dialog
// =======================================================

class _CategoryFormDialog extends StatefulWidget {
  final Category? category;
  final List<Category> categories;
  final ValueChanged<Category> onSave;

  const _CategoryFormDialog({
    required this.category,
    required this.categories,
    required this.onSave,
  });

  @override
  State<_CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<_CategoryFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _sortOrderController;

  int? _parentId;
  bool _isActive = true;

  bool get _isEditing => widget.category != null;

  @override
  void initState() {
    super.initState();

    final category = widget.category;

    _nameController = TextEditingController(
      text: category?.name ?? '',
    );

    _descriptionController = TextEditingController(
      text: category?.description ?? '',
    );

    _sortOrderController = TextEditingController(
      text: (category?.sortOrder ?? 0).toString(),
    );

    _parentId = category?.parentId;
    _isActive = category?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _sortOrderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final parentOptions = widget.categories.where((item) {
      return item.id != widget.category?.id;
    }).toList();

    return AlertDialog(
      title: Text(_isEditing ? 'تعديل التصنيف' : 'إضافة تصنيف جديد'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildNameField(),
                const SizedBox(height: 14),
                _buildDescriptionField(),
                const SizedBox(height: 14),
                DropdownButtonFormField<int?>(
                  initialValue: _parentId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'التصنيف الرئيسي',
                    prefixIcon: Icon(Icons.account_tree_outlined),
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('بدون - تصنيف رئيسي'),
                    ),
                    ...parentOptions.map(
                      (item) => DropdownMenuItem<int?>(
                        value: item.id,
                        child: Text(item.name),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() => _parentId = value);
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _sortOrderController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'ترتيب العرض',
                    prefixIcon: Icon(Icons.sort_rounded),
                  ),
                  validator: (value) {
                    final number = int.tryParse(value ?? '');

                    if (number == null || number < 0) {
                      return 'أدخل رقماً صحيحاً أكبر من أو يساوي صفر';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(
                      alpha: 0.45,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    child: SwitchListTile(
                      value: _isActive,
                      onChanged: (value) {
                        setState(() => _isActive = value);
                      },
                      title: const Text('تصنيف نشط'),
                      subtitle: const Text(
                        'إظهار التصنيف ضمن الخيارات المتاحة',
                      ),
                      secondary: Icon(
                        Icons.check_circle_outline_rounded,
                        color: colors.primary,
                      ),
                    ),
                  ),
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
          onPressed: _submit,
          icon: const Icon(Icons.save_rounded),
          label: Text(_isEditing ? 'حفظ التعديلات' : 'إضافة'),
        ),
      ],
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      autofocus: true,
      maxLength: 100,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        labelText: 'اسم التصنيف',
        hintText: 'مثال: المشروبات',
        prefixIcon: Icon(Icons.category_outlined),
        counterText: '',
      ),
      validator: (value) {
        final name = value?.trim() ?? '';

        if (name.isEmpty) return 'اسم التصنيف مطلوب';
        if (name.length > 100) return 'الاسم طويل جداً';

        return null;
      },
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      maxLines: 3,
      maxLength: 500,
      decoration: const InputDecoration(
        labelText: 'الوصف (اختياري)',
        hintText: 'اكتب وصفاً مختصراً للتصنيف',
        prefixIcon: Icon(Icons.description_outlined),
        alignLabelWithHint: true,
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final oldCategory = widget.category;

    final model = Category(
      id: oldCategory?.id ?? 0,
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      parentId: _parentId,
      imagePath: oldCategory?.imagePath,
      isActive: _isActive,
      sortOrder: int.parse(_sortOrderController.text.trim()),
      createdAt: oldCategory?.createdAt ?? now,
      updatedAt: now,
    );

    widget.onSave(model);
    Navigator.pop(context);
  }
}

// =======================================================
// Empty state
// =======================================================

class _EmptyCategoriesView extends StatelessWidget {
  final bool searching;
  final VoidCallback onAdd;

  const _EmptyCategoriesView({
    required this.searching,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                searching ? Icons.search_off_rounded : Icons.category_outlined,
                size: 48,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              searching ? 'لا توجد نتائج مطابقة' : 'لا توجد تصنيفات حتى الآن',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب البحث بكلمة أخرى'
                  : 'ابدأ بتنظيم منتجاتك من خلال إضافة أول تصنيف',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            if (!searching) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: const Text('إضافة أول تصنيف'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// =======================================================
// Error state
// =======================================================

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 54,
              color: colors.error,
            ),
            const SizedBox(height: 12),
            const Text(
              'تعذر تحميل التصنيفات',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}
