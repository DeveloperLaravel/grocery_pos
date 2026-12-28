import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../repositories/customer_profile_repository.dart';

@lazySingleton
class SaveProfile {
  final CustomerProfileRepository repository;
  const SaveProfile(this.repository);
  Future<int> call({
    int? id,
    required String name,
    required String phone,
    required bool credit,
    required String limit,
  }) {
    final amount = credit ? readMoney(limit) : 0;
    if (name.trim().isEmpty || amount == null || (credit && amount == 0)) {
      throw const FormatException('أدخل الاسم وسقفًا موجبًا عند السماح بالدين');
    }
    return repository.save(
      id: id,
      name: name.trim(),
      phone: phone.trim().isEmpty ? null : phone.trim(),
      credit: credit,
      limitMillimes: amount,
    );
  }
}
