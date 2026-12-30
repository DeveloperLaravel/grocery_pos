import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import '../../domain/entities/checkout.dart';
import '../../domain/repositories/checkout_repository.dart';
import '../datasources/checkout_local_source.dart';

@LazySingleton(as: CheckoutRepository)
class DriftCheckoutRepository implements CheckoutRepository {
  final CheckoutLocalSource _source;
  DriftCheckoutRepository(AppDatabase db) : _source = CheckoutLocalSource(db);
  @override
  Future<Checkout> load(int shiftId) => _source.load(shiftId);
  @override
  Future<Map<int, Buyer>> customers() => _source.customers();
  @override
  Future<int> post(Checkout draft) => _source.post(draft);
}
