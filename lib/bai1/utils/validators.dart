class Validators {
  Validators._(); // không cho khởi tạo

  /// Kiểm tra email hợp lệ
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w\.\+\-]+@[\w\-]+\.[a-zA-Z]{2,}$').hasMatch(email);
  }

  /// Kiểm tra không để trống
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập $fieldName';
    }
    return null;
  }

  /// Validate email với thông báo lỗi
  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }
    if (!isValidEmail(value.trim())) {
      return 'Email không hợp lệ';
    }
    return null;
  }
}