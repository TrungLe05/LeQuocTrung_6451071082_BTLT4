class Validators {
  Validators._();

  /// Kiểm tra tuổi hợp lệ (> 0)
  static String? ageValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Vui lòng nhập tuổi';
    final age = int.tryParse(value.trim());
    if (age == null) return 'Tuổi phải là số nguyên';
    if (age <= 0) return 'Tuổi phải > 0';
    return null;
  }

  /// Kiểm tra không để trống
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập $fieldName';
    }
    return null;
  }

  /// Kiểm tra email hợp lệ
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w\.\+\-]+@[\w\-]+\.[a-zA-Z]{2,}$').hasMatch(email);
  }
}