import 'dart:io';

import 'package:flutter/material.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/database/daos/master_data/products/product_images_dao.dart';

class ProductImage extends StatelessWidget {
  final int productId;
  final Widget fallback;

  const ProductImage({
    super.key,
    required this.productId,
    required this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: getIt<ProductImagesDao>().getPrimaryImagePath(productId),
      builder: (context, snapshot) {
        final path = snapshot.data?.trim();
        if (path == null || path.isEmpty) {
          return Center(child: fallback);
        }

        final isNetwork = path.startsWith('http://') ||
            path.startsWith('https://');

        return Image(
          image: isNetwork ? NetworkImage(path) : FileImage(File(path)),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Center(child: fallback),
        );
      },
    );
  }
}
