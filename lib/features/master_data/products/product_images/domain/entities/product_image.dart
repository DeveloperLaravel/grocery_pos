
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
