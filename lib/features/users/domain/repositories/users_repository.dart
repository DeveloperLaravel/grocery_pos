import '../entities/users.dart';

abstract interface class StaffUsersRepository {
  Future<List<StaffUsersItem>> execute(StaffUsersRequest c);
}
