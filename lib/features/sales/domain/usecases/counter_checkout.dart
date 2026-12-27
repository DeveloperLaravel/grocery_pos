import 'package:injectable/injectable.dart';
import '../entities/checkout.dart';
import '../repositories/checkout_repository.dart';

@lazySingleton
class CounterCheckout {
  final CheckoutRepository repository;
  const CounterCheckout(this.repository);
  Future<Checkout> start(int shiftId) => repository.load(shiftId);
  Future<Checkout> select(
    Checkout draft,
    int? id, {
    required bool refresh,
  }) async {
    final people = refresh ? await repository.customers() : draft.people;
    if (id != null && !people.containsKey(id)) {
      throw StateError('حساب العميل غير متاح');
    }
    return draft.copyWith(people: people, client: id, tender: '');
  }

  Future<int> confirm(Checkout draft) {
    final issue = draft.issue;
    if (issue != null) throw StateError(issue);
    return repository.post(draft);
  }
}
