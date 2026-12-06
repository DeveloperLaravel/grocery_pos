
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/customer_payment_allocation.dart';
import '../models/customer_payment_allocation_model.dart';

extension CustomerPaymentAllocationDbMapper
    on CustomerPaymentAllocationDb {
  CustomerPaymentAllocationModel toModel() {
    return CustomerPaymentAllocationModel(
      id: id,
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
      createdAt: createdAt,
    );
  }
}

extension CustomerPaymentAllocationModelMapper
    on CustomerPaymentAllocationModel {
  CustomerPaymentAllocation toEntity() {
    return CustomerPaymentAllocation(
      id: id,
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
      createdAt: createdAt,
    );
  }
}

extension CustomerPaymentAllocationEntityMapper
    on CustomerPaymentAllocation {
  CustomerPaymentAllocationModel toModel() {
    return CustomerPaymentAllocationModel(
      id: id,
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
      createdAt: createdAt,
    );
  }
}
