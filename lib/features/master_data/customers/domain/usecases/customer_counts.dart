import '../entities/customer.dart';

typedef CustomerCounts = ({int total, int active, int inactive});
CustomerCounts countCustomers(Iterable<Customer> customers) {
  int total = 0, active = 0;
  for (final customer in customers) {
    total++;
    if (customer.isActive) active++;
  }
  return (total: total, active: active, inactive: total - active);
}
