
abstract class PurchaseItem {
  int get id;

  int get purchaseOrderId;
  int get productId;
  int? get productUnitId;

  String get productName;
  String get unitName;

  double get quantity;
  double get conversionFactor;
  double get baseQuantity;

  double get unitPrice;
  double get baseUnitCost;
  double get total;

  String? get notes;
}
