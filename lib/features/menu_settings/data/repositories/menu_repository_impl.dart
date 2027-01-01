import 'package:injectable/injectable.dart';
import '../../domain/entities/menu_order.dart';
import '../../domain/repositories/menu_repository.dart';
import '../datasources/menu_preferences.dart';

@LazySingleton(as: MenuRepository)
class MenuRepositoryImpl implements MenuRepository {
  final MenuPreferences prefs;
  MenuRepositoryImpl(this.prefs);
  @override
  MenuOrder read() => MenuOrder.decode(prefs.read());
  @override
  Future<void> save(MenuOrder order) => prefs.write(order.encode());
}
