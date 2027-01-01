import '../../../../core/staff/access.dart';

void validateLogin(String name, String password) {
  if (name.trim().isEmpty || name.length > 64) {
    throw const StaffError('أدخل اسمًا من 1 إلى 64 حرفًا');
  }
  if (password.isEmpty || password.length > 128) {
    throw const StaffError('أدخل كلمة المرور');
  }
}

void validatePassword(String value) {
  if (value.trim().length < 12 || value.length > 128) {
    throw const StaffError('اختر كلمة مرور من 12 إلى 128 حرفًا');
  }
}
