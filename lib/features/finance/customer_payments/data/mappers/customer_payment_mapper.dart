
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/customer_payment.dart';
import '../models/customer_payment_model.dart';

extension CustomerPaymentDbMapper on CustomerPaymentDb {
  CustomerPaymentModel toModel() {
    return CustomerPaymentModel(
      id: id,
      customerId: customerId,
      paymentMethodId: paymentMethodId,
      amount: amount,
      referenceNumber: referenceNumber,
      transactionReference: transactionReference,
      paymentDate: paymentDate,
      status: status,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension CustomerPaymentModelMapper on CustomerPaymentModel {
  CustomerPayment toEntity() {
    return CustomerPayment(
      id: this.id,
      customerId: this.customerId,
      paymentMethodId: this.paymentMethodId,
      amount: this.amount,
      referenceNumber: this.referenceNumber,
      transactionReference: this.transactionReference,
      paymentDate: this.paymentDate,
      status: this.status,
      notes: this.notes,
      createdAt: this.createdAt,
      updatedAt: this.updatedAt,
    );
  }
}

extension CustomerPaymentEntityMapper on CustomerPayment {
  CustomerPaymentModel toModel() {
    return CustomerPaymentModel(
      id: this.id,
      customerId: this.customerId,
      paymentMethodId: this.paymentMethodId,
      amount: this.amount,
      referenceNumber: this.referenceNumber,
      transactionReference: this.transactionReference,
      paymentDate: this.paymentDate,
      status: this.status,
      notes: this.notes,
      createdAt: this.createdAt,
      updatedAt: this.updatedAt,
    );
  }
}
