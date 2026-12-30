import '../../domain/entities/auth.dart';
import '../models/auth_model.dart';

extension StaffAuthMapping on StaffAuthModel {
  StaffAuthItem domain() => StaffAuthItem(
    row['first'] as bool,
    row['name'] as String,
    row['admin'] as bool,
  );
}
