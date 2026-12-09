import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/image_storage_service.dart';
import '../../domain/entities/brand.dart';
import '../../data/models/brand_model.dart';
import '../brand/brand_bloc.dart';
import '../brand/brand_event.dart';
import '../brand/brand_state.dart';

class BrandPage extends StatelessWidget {
  final ImageStorageService imageStorageService;

  const BrandPage({
    super.key,
    required this.imageStorageService,
  });

  @override
  Widget build(BuildContext context) {
    return _BrandView(imageStorageService: imageStorageService);
  }
}

class _BrandView extends StatefulWidget {
  final ImageStorageService imageStorageService;

  const _BrandView({required this.imageStorageService});

  @override
  State<_BrandView> createState() => _BrandViewState();
}

class _BrandViewState extends State<_BrandView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final bloc = context.read<BrandBloc>();
    bloc
      ..add(const BrandEvent.watchRequested())
      ..add(const BrandEvent.loadRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    context.read<BrandBloc>().add(
          BrandEvent.searchChanged(value),
        );
  }

  Future<void> _openForm({Brand? brand}) async {
    final result = await showDialog<Brand>(
      context: context,
      builder: (_) => BrandFormDialog(
        brand: brand,
        imageStorageService: widget.imageStorageService,
      ),
    );

    if (!mounted || result == null) return;

    final bloc = context.read<BrandBloc>();

    if (brand == null) {
      bloc.add(BrandEvent.createRequested(result));
    } else {
      bloc.add(BrandEvent.updateRequested(result));
    }
  }

  Future<void> _deleteBrand(Brand brand) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: Colors.red,
            size: 34,
          ),
          title: const Text('حذف العلامة التجارية'),
          content: Text(
            'هل أنت متأكد من حذف العلامة التجارية "${brand.name}"؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      context.read<BrandBloc>().add(
            BrandEvent.deleteRequested(brand.id),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocListener<BrandBloc, BrandState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;

        if (message == null || message.isEmpty) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor:
                  state.errorMessage != null ? colors.error : colors.primary,
            ),
          );

        context.read<BrandBloc>().add(
              const BrandEvent.clearMessages(),
            );
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('العلامات التجارية'),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () {
                context.read<BrandBloc>().add(
                      const BrandEvent.loadRequested(),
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
              _buildHeader(context),
              Expanded(
                child: _buildContent(context),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'brands-add',
          onPressed: () => _openForm(),
          icon: const Icon(Icons.add_rounded),
          label: const Text('إضافة علامة تجارية'),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          BlocBuilder<BrandBloc, BrandState>(
            builder: (context, state) {
              final total = state.brands.length;
              final active =
                  state.brands.where((brand) => brand.isActive).length;
              final inactive = total - active;

              return Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'الإجمالي',
                      value: total.toString(),
                      icon: Icons.business_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      title: 'نشطة',
                      value: active.toString(),
                      icon: Icons.check_circle_outline,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      title: 'غير نشطة',
                      value: inactive.toString(),
                      icon: Icons.pause_circle_outline,
                      color: Colors.orange,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _searchController,
            onChanged: _search,
            decoration: InputDecoration(
              hintText: 'ابحث عن علامة تجارية...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, child) {
                  if (value.text.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return IconButton(
                    onPressed: () {
                      _searchController.clear();
                      _search('');
                    },
                    icon: const Icon(Icons.close_rounded),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return BlocBuilder<BrandBloc, BrandState>(
      builder: (context, state) {
        if (state.isLoading && state.brands.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state.errorMessage != null && state.brands.isEmpty) {
          return _ErrorView(
            message: state.errorMessage!,
            onRetry: () {
              context.read<BrandBloc>().add(
                    const BrandEvent.loadRequested(),
                  );
            },
          );
        }

        final brands = state.filteredBrands;

        if (brands.isEmpty) {
          return _EmptyView(
            searching: state.searchQuery.isNotEmpty,
            onAdd: () => _openForm(),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<BrandBloc>().add(
                  const BrandEvent.loadRequested(),
                );
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              final columns = width >= 1200
                  ? 4
                  : width >= 800
                      ? 3
                      : width >= 550
                          ? 2
                          : 1;

              if (columns == 1) {
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    4,
                    20,
                    100,
                  ),
                  itemCount: brands.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _BrandCard(
                      brand: brands[index],
                      onEdit: () => _openForm(brand: brands[index]),
                      onDelete: () => _deleteBrand(brands[index]),
                    );
                  },
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  4,
                  20,
                  100,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.65,
                ),
                itemCount: brands.length,
                itemBuilder: (context, index) {
                  return _BrandCard(
                    brand: brands[index],
                    onEdit: () => _openForm(brand: brands[index]),
                    onDelete: () => _deleteBrand(brands[index]),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

// ======================================================
// Statistics Card
// ======================================================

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
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// Brand Card
// ======================================================

class _BrandCard extends StatelessWidget {
  final Brand brand;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _BrandCard({
    required this.brand,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: brand.imagePath != null && brand.imagePath!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: _BrandImage(path: brand.imagePath!),
                        )
                      : Icon(
                          Icons.branding_watermark_rounded,
                          color: colors.primary,
                          size: 26,
                        ),
                ),
                const Spacer(),
                _StatusBadge(isActive: brand.isActive),
                PopupMenuButton<String>(
                  tooltip: 'المزيد',
                  onSelected: (value) {
                    if (value == 'edit') onEdit();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit_outlined, size: 19),
                          SizedBox(width: 10),
                          Text('تعديل'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 19,
                          ),
                          SizedBox(width: 10),
                          Text('حذف'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              brand.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: Text(
                brand.description?.isNotEmpty == true
                    ? brand.description!
                    : 'لا يوجد وصف',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ),
            Divider(color: colors.outlineVariant),
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${brand.createdAt.year}/${brand.createdAt.month}/${brand.createdAt.day}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  visualDensity: VisualDensity.compact,
                  tooltip: 'تعديل',
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 19,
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

// ======================================================
// Status Badge
// ======================================================

class _StatusBadge extends StatelessWidget {
  final bool isActive;

  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final color = isActive ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isActive ? 'نشطة' : 'غير نشطة',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _BrandImage extends StatelessWidget {
  final String path;

  const _BrandImage({required this.path});

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(
      Icons.branding_watermark_rounded,
      color: Theme.of(context).colorScheme.primary,
    );

    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback,
      );
    }

    return Image.file(
      File(path),
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}

class _ImagePickerField extends StatelessWidget {
  final String imagePath;
  final VoidCallback onPick;
  final VoidCallback? onClear;

  const _ImagePickerField({
    required this.imagePath,
    required this.onPick,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final hasImage = imagePath.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.upload_file_outlined),
          label: Text(hasImage ? 'تغيير الصورة' : 'اختيار صورة من الجهاز'),
        ),
        if (hasImage) ...[
          const SizedBox(height: 10),
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.outlineVariant),
            ),
            clipBehavior: Clip.antiAlias,
            child: _BrandImage(path: imagePath),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.clear, size: 18),
              label: const Text('إزالة الصورة'),
            ),
          ),
        ],
      ],
    );
  }
}

// ======================================================
// Empty View
// ======================================================

class _EmptyView extends StatelessWidget {
  final bool searching;
  final VoidCallback onAdd;

  const _EmptyView({
    required this.searching,
    required this.onAdd,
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
              searching
                  ? Icons.search_off_rounded
                  : Icons.branding_watermark_outlined,
              size: 65,
              color: colors.primary,
            ),
            const SizedBox(height: 16),
            Text(
              searching ? 'لا توجد نتائج' : 'لا توجد علامات تجارية',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب البحث باسم آخر'
                  : 'ابدأ بإضافة أول علامة تجارية',
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (!searching) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text('إضافة علامة تجارية'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ======================================================
// Error View
// ======================================================

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.red,
              size: 50,
            ),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}

class BrandFormDialog extends StatefulWidget {
  final Brand? brand;
  final ImageStorageService imageStorageService;

  const BrandFormDialog({
    super.key,
    this.brand,
    required this.imageStorageService,
  });

  @override
  State<BrandFormDialog> createState() => _BrandFormDialogState();
}

class _BrandFormDialogState extends State<BrandFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _imagePathController;
  late bool _isActive;

  bool get _isEditing => widget.brand != null;

  @override
  void initState() {
    super.initState();
    final brand = widget.brand;
    _nameController = TextEditingController(text: brand?.name ?? '');
    _descriptionController =
        TextEditingController(text: brand?.description ?? '');
    _imagePathController = TextEditingController(text: brand?.imagePath ?? '');
    _isActive = brand?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _imagePathController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final path = await widget.imageStorageService.pickAndStoreImage(
      folder: 'brands',
    );
    if (!mounted || path == null) return;

    setState(() {
      _imagePathController.text = path;
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final brand = widget.brand;
    Navigator.of(context).pop(
      BrandModel(
        id: brand?.id ?? 0,
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        imagePath: _imagePathController.text.trim().isEmpty
            ? null
            : _imagePathController.text.trim(),
        isActive: _isActive,
        createdAt: brand?.createdAt ?? now,
        updatedAt: now,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(
        _isEditing ? 'تعديل العلامة التجارية' : 'إضافة علامة تجارية',
      ),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  autofocus: true,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'اسم العلامة التجارية',
                    prefixIcon: Icon(Icons.storefront_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال اسم العلامة التجارية';
                    }
                    if (value.trim().length < 2) {
                      return 'يجب ألا يقل الاسم عن حرفين';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'الوصف',
                    prefixIcon: Icon(Icons.description_outlined),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 14),
                _ImagePickerField(
                  imagePath: _imagePathController.text,
                  onPick: _pickImage,
                  onClear: _imagePathController.text.isEmpty
                      ? null
                      : () {
                          setState(() {
                            _imagePathController.clear();
                          });
                        },
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('علامة تجارية نشطة'),
                  value: _isActive,
                  activeThumbColor: colors.primary,
                  onChanged: (value) {
                    setState(() => _isActive = value);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(_isEditing ? 'حفظ التعديلات' : 'إضافة'),
        ),
      ],
    );
  }
}
