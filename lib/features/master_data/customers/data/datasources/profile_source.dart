import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:grocery_pos/core/database/app_database.dart';


@lazySingleton
class ProfileSource {
  final AppDatabase db;
  ProfileSource(this.db);
  Future<int> save({
    int? id,
    required String name,
    String? phone,
    required bool credit,
    required int limitMillimes,
  }) async {
    final fields = CustomersCompanion(
      name: Value(name),
      phone: Value(phone),
      allowCredit: Value(credit),
      creditLimit: Value(limitMillimes / 1000),
    );
    if (id == null) return db.customersDao.insertCustomer(fields);
    if (await db.customersDao.updateCustomer(id: id, customer: fields) != 1)
      // ignore: curly_braces_in_flow_control_structures
      throw StateError('الحساب غير موجود');
    return id;
  }
}
