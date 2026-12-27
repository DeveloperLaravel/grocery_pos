abstract interface class CustomerProfileRepository {
  Future<int> save({
    int? id,
    required String name,
    String? phone,
    required bool credit,
    required int limitMillimes,
  });
}
