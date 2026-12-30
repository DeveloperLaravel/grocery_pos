import 'package:grocery_pos/core/database/app_database.dart';
import '../../domain/entities/checkout.dart';

abstract final class CheckoutMapper {
  static CounterItem item(ProductDb p) =>
      (id: p.id, name: p.name, baseUnit: p.baseUnit, salePrice: p.salePrice);
  static Buyer buyer(CustomerDb c) => (
    id: c.id,
    name: c.name,
    phone: c.phone,
    currentBalance: c.currentBalance,
    allowCredit: c.allowCredit,
    creditLimit: c.creditLimit,
  );
}
