import 'dart:io';

import 'package:grocery_pos/core/services/product_media.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/product_photo.dart';
import 'package:desktop_drop/desktop_drop.dart';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_image.dart';
import '../bloc/product_images_bloc.dart';
import '../bloc/product_images_event.dart';
import '../bloc/product_images_state.dart';

Future<String> _storePickedImage(PlatformFile file) async {
  final path = file.path;
  if (path != null && path.isNotEmpty && !path.startsWith('content:')) {
    return ProductMedia.store(path);
  }
  final temp = await Directory.systemTemp.createTemp('product_image_');
  try {
    final source = File.fromUri(temp.uri.resolve('source'));
    await source.writeAsBytes(await file.readAsBytes());
    return await ProductMedia.store(source.path);
  } finally {
    await temp.delete(recursive: true);
  }
}

class ProductImagesPage extends StatelessWidget {
  final int productId;
  final ProductImagesBloc bloc;

  const ProductImagesPage({
    super.key,
    required this.productId,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => bloc,
      child: _ProductImagesView(productId: productId),
    );
  }
}

class _ProductImagesView extends StatefulWidget {
  final int productId;

  const _ProductImagesView({required this.productId});

  @override
  State<_ProductImagesView> createState() => _ProductImagesViewState();
}

class _ProductImagesViewState extends State<_ProductImagesView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ProductImagesBloc>().add(
        ProductImagesEvent.watch(productId: widget.productId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('صور المنتج'),
          actions: [
            IconButton(
              tooltip: 'تحديث الصور',
              onPressed: _refresh,
              icon: const Icon(Icons.refresh_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: DropTarget(
          onDragDone: (details) => _pickImages(
            details.files
                .map((f) => (name: f.name, store: () => ProductMedia.store(f.path)))
                .toList(),
          ),
          child: _content(),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'product-images-add',
          onPressed: _pickImages,
          icon: const Icon(Icons.add_photo_alternate_rounded),
          label: const Text('إضافة صور'),
        ),
      ),
    );
  }

  Widget _content() {
    final colors = Theme.of(context).colorScheme;
    return BlocConsumer<ProductImagesBloc, ProductImagesState>(
      listener: (context, state) {
        state.maybeWhen(
          error: (message, images, productId) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message), backgroundColor: colors.error),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: (productId) =>
              const Center(child: CircularProgressIndicator()),
          loaded: (productId, images, isWatching, isProcessing) {
            return _buildContent(context, images, isProcessing: isProcessing);
          },
          processing: (productId, images, operation) {
            return _buildContent(context, images, isProcessing: true);
          },
          error: (message, images, productId) {
            if (images.isNotEmpty) {
              return _buildContent(context, images);
            }

            return _buildError(context, message);
          },
        );
      },
    );
  }

  // =====================================================
  // CONTENT
  // =====================================================

  Widget _buildContent(
    BuildContext context,
    List<ProductImage> images, {
    bool isProcessing = false,
  }) {
    return Column(
      children: [
        _buildSummary(context, images),
        Expanded(
          child: images.isEmpty
              ? _buildEmpty(context)
              : _buildGrid(context, images, isProcessing: isProcessing),
        ),
        if (isProcessing) const LinearProgressIndicator(minHeight: 3),
      ],
    );
  }

  // =====================================================
  // SUMMARY
  // =====================================================

  Widget _buildSummary(BuildContext context, List<ProductImage> images) {
    final colors = Theme.of(context).colorScheme;
    final primaryCount = images.where((e) => e.isPrimary).length;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          _SummaryItem(
            icon: Icons.photo_library_outlined,
            label: 'إجمالي الصور',
            value: images.length.toString(),
          ),
          const Spacer(),
          Container(width: 1, height: 45, color: colors.outlineVariant),
          const Spacer(),
          _SummaryItem(
            icon: Icons.star_rounded,
            label: 'الصورة الرئيسية',
            value: primaryCount > 0 ? 'محددة' : 'غير محددة',
            color: primaryCount > 0 ? colors.tertiary : null,
          ),
        ],
      ),
    );
  }

  // =====================================================
  // GRID
  // =====================================================

  Widget _buildGrid(
    BuildContext context,
    List<ProductImage> images, {
    required bool isProcessing,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final columns = width >= 1200
            ? 5
            : width >= 850
            ? 4
            : width >= 550
            ? 3
            : 2;

        return GridView.builder(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 90),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.78,
          ),
          itemCount: images.length,
          itemBuilder: (context, index) {
            final image = images[index];

            return _ProductImageCard(
              image: image,
              disabled: isProcessing,
              onPrimary: () => _setPrimary(image),
              onEdit: () => _editImage(image),
              onDelete: () => _deleteImage(image),
              onPreview: () => _previewImage(image),
            );
          },
        );
      },
    );
  }

  // =====================================================
  // EMPTY
  // =====================================================

  Widget _buildEmpty(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                Icons.add_photo_alternate_outlined,
                size: 52,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'لا توجد صور لهذا المنتج',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'أضف صور المنتج لتسهيل التعرف عليه',
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _pickImages,
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('إضافة أول صورة'),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // ERROR
  // =====================================================

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 14),
            const Text(
              'حدث خطأ أثناء تحميل الصور',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _refresh,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // PICK IMAGES
  // =====================================================

  Future<void> _pickImages([
    List<({String name, Future<String> Function() store})>? dropped,
  ]) async {
    try {
      final files = dropped ??
          (await FilePicker.pickFiles(type: FileType.image))
              .map((f) => (name: f.name, store: () => _storePickedImage(f)))
              .toList();

      if (!mounted || files.isEmpty) return;

      final bloc = context.read<ProductImagesBloc>();

      final state = bloc.state;
      final existingImages = state.maybeWhen(
        loaded: (_, images, _, _) => images,
        processing: (_, images, _) => images,
        error: (_, images, _) => images,
        orElse: () => <ProductImage>[],
      );

      var sortOrder = existingImages.length;

      for (var index = 0; index < files.length; index++) {
        final file = files[index];
        final path = await file.store();
        if (!mounted) return;

        final now = DateTime.now();

        final image = ProductImageDraft(
          id: 0,
          productId: widget.productId,
          imagePath: path,
          imageName: file.name,
          isPrimary: existingImages.isEmpty && sortOrder == 0,
          sortOrder: sortOrder++,
          createdAt: now,
          updatedAt: now,
        );

        bloc.add(ProductImagesEvent.insert(image: image));
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage('تعذرت إضافة الصور: $e', isError: true);
    }
  }

  void _setPrimary(ProductImage image) {
    context.read<ProductImagesBloc>().add(
      ProductImagesEvent.setPrimary(
        productId: widget.productId,
        imageId: image.id,
      ),
    );
  }

  // =====================================================
  // EDIT
  // =====================================================

  Future<void> _editImage(ProductImage image) async {
    final result = await showDialog<ProductImageDraft>(
      context: context,
      builder: (_) => _EditProductImageDialog(image: image),
    );

    if (!mounted || result == null) return;

    context.read<ProductImagesBloc>().add(
      ProductImagesEvent.update(image: result),
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _deleteImage(ProductImage image) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: Colors.red,
            size: 35,
          ),
          title: const Text('حذف الصورة'),
          content: Text(
            'هل أنت متأكد من حذف الصورة "${image.imageName ?? 'بدون اسم'}"؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    context.read<ProductImagesBloc>().add(
      ProductImagesEvent.delete(id: image.id),
    );
  }

  // =====================================================
  // PREVIEW
  // =====================================================

  void _previewImage(ProductImage image) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                color: Theme.of(context).colorScheme.surface,
                constraints: const BoxConstraints(
                  maxHeight: 650,
                  maxWidth: 850,
                ),
                child: ProductPhoto(image.imagePath, preview: true),
              ),
            ),
            IconButton.filledTonal(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // REFRESH
  // =====================================================

  void _refresh() {
    context.read<ProductImagesBloc>().add(
      ProductImagesEvent.load(productId: widget.productId),
    );
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }
}

// =======================================================
// SUMMARY ITEM
// =======================================================

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 28, color: color ?? colors.primary),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
            ),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// =======================================================
// IMAGE CARD
// =======================================================

class _ProductImageCard extends StatelessWidget {
  final ProductImage image;
  final bool disabled;
  final VoidCallback onPrimary;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onPreview;

  const _ProductImageCard({
    required this.image,
    required this.disabled,
    required this.onPrimary,
    required this.onEdit,
    required this.onDelete,
    required this.onPreview,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                InkWell(
                  onTap: onPreview,
                  child: ProductPhoto(image.imagePath, preview: false),
                ),
                if (image.isPrimary)
                  Positioned(
                    top: 9,
                    right: 9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colors.tertiary,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 14,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'رئيسية',
                            style: TextStyle(
                              color: colors.onTertiary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  top: 5,
                  left: 5,
                  child: PopupMenuButton<String>(
                    enabled: !disabled,
                    tooltip: 'خيارات الصورة',
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                    color: colors.surface,
                    onSelected: (value) {
                      if (value == 'primary') onPrimary();
                      if (value == 'edit') onEdit();
                      if (value == 'delete') onDelete();
                    },
                    itemBuilder: (_) => [
                      if (!image.isPrimary)
                        const PopupMenuItem(
                          value: 'primary',
                          child: ListTile(
                            leading: Icon(Icons.star_outline),
                            title: Text('تعيين كرئيسية'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      const PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          leading: Icon(Icons.edit_outlined),
                          title: Text('تعديل البيانات'),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: ListTile(
                          leading: Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          title: Text(
                            'حذف الصورة',
                            style: TextStyle(color: Colors.red),
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(9, 8, 9, 3),
            child: Text(
              image.imageName ?? 'صورة المنتج',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(9, 0, 9, 8),
            child: Row(
              children: [
                Icon(
                  Icons.sort_rounded,
                  size: 14,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  'الترتيب ${image.sortOrder + 1}',
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                if (image.isPrimary)
                  Icon(Icons.check_circle, size: 17, color: colors.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// EDIT DIALOG
// =======================================================

class _EditProductImageDialog extends StatefulWidget {
  final ProductImage image;

  const _EditProductImageDialog({required this.image});

  @override
  State<_EditProductImageDialog> createState() =>
      _EditProductImageDialogState();
}

class _EditProductImageDialogState extends State<_EditProductImageDialog> {
  String? replacement;
  late final TextEditingController _nameController;
  late final TextEditingController _orderController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.image.imageName ?? '');

    _orderController = TextEditingController(
      text: (widget.image.sortOrder + 1).toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _orderController.dispose();
    super.dispose();
  }

  void _save() {
    final order = int.tryParse(_orderController.text.trim());

    if (order == null || order < 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل ترتيباً صحيحاً يبدأ من 1')),
      );
      return;
    }

    final updated = ProductImageDraft(
      id: widget.image.id,
      productId: widget.image.productId,
      imagePath: replacement ?? widget.image.imagePath,
      imageName: _nameController.text.trim(),
      isPrimary: widget.image.isPrimary,
      sortOrder: order - 1,
      createdAt: widget.image.createdAt,
      updatedAt: DateTime.now(),
    );

    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تعديل بيانات الصورة'),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم الصورة',
                prefixIcon: Icon(Icons.image_outlined),
              ),
            ),
            const SizedBox(height: 15),
            TextButton.icon(
              icon: const Icon(Icons.image),
              label: Text(
                replacement == null ? 'استبدال الصورة' : 'تم اختيار بديل',
              ),
              onPressed: () async {
                try {
                  final file = await FilePicker.pickFile(type: FileType.image);
                  if (file == null) return;
                  final path = await _storePickedImage(file);
                  if (mounted) setState(() => replacement = path);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('$e')));
                  }
                }
              },
            ),
            TextField(
              controller: _orderController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ترتيب الصورة',
                prefixIcon: Icon(Icons.sort_rounded),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_outlined),
          label: const Text('حفظ'),
        ),
      ],
    );
  }
}
