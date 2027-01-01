import '../entities/menu_order.dart';

abstract interface class MenuRepository {
  MenuOrder read();
  Future<void> save(MenuOrder order);
}
