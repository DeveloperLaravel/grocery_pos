import '../entities/auth.dart';

abstract interface class StaffAuthRepository {
  Future<List<StaffAuthItem>> execute(StaffAuthRequest c);
}
