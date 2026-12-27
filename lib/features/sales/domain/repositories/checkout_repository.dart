import '../entities/checkout.dart';

abstract interface class CheckoutRepository {
  Future<Checkout> load(int shiftId);
  Future<Map<int, Buyer>> customers();
  Future<int> post(Checkout draft);
}
