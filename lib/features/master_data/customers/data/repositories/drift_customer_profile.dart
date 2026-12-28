import 'package:injectable/injectable.dart';
import '../datasources/profile_source.dart';
import '../../domain/repositories/customer_profile_repository.dart';

@LazySingleton(as: CustomerProfileRepository)
class DriftCustomerProfile implements CustomerProfileRepository {
  final ProfileSource source;
  const DriftCustomerProfile(this.source);

  @override
  Future<int> save({
    int? id, required String name, String? phone,
    required bool credit, required int limitMillimes,
  }) => source.save(id: id, name: name, phone: phone,
      credit: credit, limitMillimes: limitMillimes);
}
