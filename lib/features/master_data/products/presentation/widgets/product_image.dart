import 'dart:io';

import 'package:flutter/material.dart';
import 'package:grocery_pos/app/di/injection.dart';
import '../../product_images/domain/usecases/watch_product_images.dart';

class ProductImage extends StatefulWidget {
  final int productId;
  final Widget fallback;

  const ProductImage({
    super.key,
    required this.productId,
    required this.fallback,
  });

  @override
  State<ProductImage> createState() => _ProductImageState();
}

class _ProductImageState extends State<ProductImage> {
  late Stream<String?> _paths;
  @override
  void initState() {
    super.initState();
    _bind();
  }

  void _bind() {
    _paths = getIt<WatchProductImages>().primaryPath(widget.productId);
  }

  @override
  void didUpdateWidget(ProductImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productId != widget.productId) {
      _bind();
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      key: ValueKey(widget.productId),
      stream: _paths,
      builder: (context, snapshot) {
        final path = snapshot.data?.trim();
        if (path == null || path.isEmpty) {
          return Center(child: widget.fallback);
        }

        final isNetwork =
            path.startsWith('http://') || path.startsWith('https://');

        return Image(
          image: isNetwork ? NetworkImage(path) : FileImage(File(path)),
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Center(child: widget.fallback),
        );
      },
    );
  }
}
