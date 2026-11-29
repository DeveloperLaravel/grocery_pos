
abstract class ProductBarcode {
  const ProductBarcode();

  int get id;

  int get productId;

  int? get productUnitId;

  String get barcode;

  String get barcodeType;

  String? get source;

  bool get isDefault;

  bool get isActive;

  DateTime get createdAt;

  DateTime get updatedAt;
}