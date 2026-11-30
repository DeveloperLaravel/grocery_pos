abstract class Product {
  const Product();

  int get id;
  String get name;
  String? get description;

  int? get categoryId;
  int? get brandId;

  String get productType;
  String get baseUnit;
  bool get allowDecimalQuantity;

  double get costPrice;
  double get salePrice;

  double get quantity;
  double get minStock;

  bool get isActive;

  DateTime get createdAt;
  DateTime get updatedAt;
}
