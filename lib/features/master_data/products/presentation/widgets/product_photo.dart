import 'dart:io';
import 'package:flutter/material.dart';
import 'package:grocery_pos/core/services/product_media.dart';

class ProductPhoto extends StatelessWidget {
  final String? path;
  final bool preview;
  const ProductPhoto(this.path, {super.key, this.preview = false});
  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.inventory_2_outlined)),
    );
    if (path == null) return fallback;
    return FutureBuilder<File>(
      key: ValueKey(path),
      future: ProductMedia.resolve(path!, small: !preview),
      builder: (_, snapshot) => snapshot.hasData
          ? Image.file(
              snapshot.data!,
              fit: preview ? BoxFit.contain : BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            )
          : fallback,
    );
  }
}
