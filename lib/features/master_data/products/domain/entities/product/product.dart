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

final class ProductDraft implements Product {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int? categoryId;
  @override
  final int? brandId;
  @override
  final String productType;
  @override
  final String baseUnit;
  @override
  final bool allowDecimalQuantity;
  @override
  final double costPrice;
  @override
  final double salePrice;
  @override
  final double minStock;
  @override
  final double quantity;
  @override
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  const ProductDraft({
    this.id = 0,
    required this.name,
    this.description,
    this.categoryId,
    this.brandId,
    this.productType = 'piece',
    this.baseUnit = 'piece',
    this.allowDecimalQuantity = false,
    this.costPrice = 0.0,
    this.salePrice = 0.0,
    this.minStock = 5.0,
    this.quantity = 0.0,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });
}
