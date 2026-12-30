import 'catalog_selection.dart';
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

  int resolveBarcode(Checkout draft, String input) {
    if (!draft.autoSearchBarcode) {
      throw StateError('الإضافة التلقائية بالباركود غير مفعّلة');
    }
    final id = draft.barcodeId(input);
    if (id == null) {
      throw StateError('الباركود غير مسجّل أو الصنف غير متاح في هذا المخزن');
    }
    if (!draft.canAdd(id)) {
      throw StateError('الكمية المتاحة لا تكفي لإضافة هذا الصنف');
    }
    return id;
  }

  Future<int> confirm(Checkout draft) {
    final issue = draft.issue;
    if (issue != null) throw StateError(issue);
    return repository.post(draft);
  }
}
