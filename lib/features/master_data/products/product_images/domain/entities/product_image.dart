abstract class ProductImage {
  const ProductImage();

  int get id;

  int get productId;

  String get imagePath;

  String? get imageName;

  bool get isPrimary;

  int get sortOrder;

  DateTime get createdAt;

  DateTime get updatedAt;
}

final class ProductImageDraft implements ProductImage {
  @override
  final int id;
  @override
  final int productId;
  @override
  final String imagePath;
  @override
  final String? imageName;
  @override
  final bool isPrimary;
  @override
  final int sortOrder;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  const ProductImageDraft({
    required this.id,
    required this.productId,
    required this.imagePath,
    this.imageName,
    this.isPrimary = false,
    this.sortOrder = 0,
    required this.createdAt,
    required this.updatedAt,
  });
}
