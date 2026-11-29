
abstract class ProductUnit {
  const ProductUnit();

  int get id;

  int get productId;

  String get unitName;

  double get conversionFactor;

  double get costPrice;

  double get salePrice;

  bool get isBaseUnit;

  bool get isDefault;

  bool get isActive;

  int get sortOrder;

  DateTime get createdAt;

  DateTime get updatedAt;
}
