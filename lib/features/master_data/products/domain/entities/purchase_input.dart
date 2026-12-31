import 'catalog.dart';
import 'product/product.dart';

enum BuyUnit { piece, pack, carton, kg, litre }
enum EntryField { name, cost, sale, pieces, packs, quantity, pieceCode, packCode, cartonCode, packSale, cartonSale, description, minimum }
enum EntryIssue { name, count, price, quantity, barcode, store, account, limit }

typedef EntryInput = ({
  BuyUnit unit, bool nested, bool english, Map<EntryField, String> fields,
  int? store, int? category, int? brand,
});

typedef EntryPlan = ({
  ProductDraft product, CatalogChanges changes, double profit,
  double stock, double value, bool rounded,
});
