
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class IsPaymentMethodCodeExists {
  final PaymentMethodsRepository repository;

  IsPaymentMethodCodeExists(this.repository);

  Future<Either<String, bool>> run(
    String code, {
    int? excludeId,
  }) {
    return repository.isCodeExists(
      code,
      excludeId: excludeId,
    );
  }
}
