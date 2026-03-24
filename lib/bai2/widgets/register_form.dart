import 'package:btlt6/bai1/widgets/avatar_header.dart';
import 'package:flutter/material.dart';
import '../utils/validators.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  // ── State ──────────────────────────────────────────────────────────────────
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Lưu thông báo lỗi riêng cho từng field
  String? _fullNameError;
  String? _emailError;
  String? _passwordError;

  bool _isChecked = false;
  bool _obscurePassword = true;
  bool _isFormValid = false;

  // Theo dõi field nào đã được chạm vào (touched) để tránh show lỗi ngay lúc mới mở app
  bool _fullNameTouched = false;
  bool _emailTouched = false;
  bool _passwordTouched = false;

  // ── Lifecycle ──────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _fullNameController.addListener(_onFullNameChanged);
    _emailController.addListener(_onEmailChanged);
    _passwordController.addListener(_onPasswordChanged);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── onChange handlers ──────────────────────────────────────────────────────
  void _onFullNameChanged() {
    if (!_fullNameTouched) return;
    setState(() {
      _fullNameError = _validateFullName(_fullNameController.text);
    });
    _updateFormValidity();
  }

  void _onEmailChanged() {
    if (!_emailTouched) return;
    setState(() {
      _emailError = _validateEmail(_emailController.text);
    });
    _updateFormValidity();
  }

  void _onPasswordChanged() {
    if (!_passwordTouched) return;
    setState(() {
      _passwordError = _validatePassword(_passwordController.text);
    });
    _updateFormValidity();
  }

  // ── Validate từng field (trả về null nếu hợp lệ) ──────────────────────────
  String? _validateFullName(String value) {
    if (value.trim().isEmpty) return 'Vui lòng nhập họ và tên';
    return null;
  }

  String? _validateEmail(String value) {
    if (value.trim().isEmpty) return 'Vui lòng nhập email';
    if (!Validators.isValidEmail(value.trim())) return 'Email không hợp lệ';
    return null;
  }

  String? _validatePassword(String value) {
    if (value.isEmpty) return 'Vui lòng nhập mật khẩu';
    return null;
  }

  // ── Tính toán lại trạng thái form ─────────────────────────────────────────
  void _updateFormValidity() {
    final valid =
        _validateFullName(_fullNameController.text) == null &&
        _validateEmail(_emailController.text) == null &&
        _validatePassword(_passwordController.text) == null &&
        _isChecked;

    if (valid != _isFormValid) setState(() => _isFormValid = valid);
  }

  // ── onFocusChange: khi rời khỏi field mới bật validate ───────────────────
  void _onFullNameFocusLost() {
    if (!_fullNameTouched) {
      _fullNameTouched = true;
      setState(() {
        _fullNameError = _validateFullName(_fullNameController.text);
      });
      _updateFormValidity();
    }
  }

  void _onEmailFocusLost() {
    if (!_emailTouched) {
      _emailTouched = true;
      setState(() {
        _emailError = _validateEmail(_emailController.text);
      });
      _updateFormValidity();
    }
  }

  void _onPasswordFocusLost() {
    if (!_passwordTouched) {
      _passwordTouched = true;
      setState(() {
        _passwordError = _validatePassword(_passwordController.text);
      });
      _updateFormValidity();
    }
  }

  void _onCheckboxChanged(bool? value) {
    setState(() => _isChecked = value ?? false);
    _updateFormValidity();
  }

  void _onSubmit() {
    // Đánh dấu tất cả đã touched khi nhấn submit
    _fullNameTouched = true;
    _emailTouched = true;
    _passwordTouched = true;

    setState(() {
      _fullNameError = _validateFullName(_fullNameController.text);
      _emailError = _validateEmail(_emailController.text);
      _passwordError = _validatePassword(_passwordController.text);
    });

    if (_isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công!'),
          backgroundColor: Color(0xFFFF8C42),
        ),
      );
    }
  }

  // ── InputDecoration helper ─────────────────────────────────────────────────
  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? errorText,
    Widget? suffixIcon,
  }) {
    final text = controller.text;
    final hasError = errorText != null;
    final isValid = text.isNotEmpty && !hasError;

    final Color borderColor;
    if (text.isEmpty) {
      borderColor = Colors.grey.shade400;
    } else if (hasError) {
      borderColor = Colors.red;
    } else {
      borderColor = Colors.green;
    }

    return InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: errorText,
      labelStyle: TextStyle(
        color: text.isEmpty
            ? Colors.grey.shade600
            : isValid
            ? Colors.green
            : Colors.red,
        fontSize: 13,
      ),
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
      errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: borderColor, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
          color: hasError ? Colors.red : const Color(0xFFFF8C42),
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AvatarHeader(),
          const SizedBox(height: 24),

          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Họ và tên ──────────────────────────────────────────────
                Focus(
                  onFocusChange: (hasFocus) {
                    if (!hasFocus) _onFullNameFocusLost();
                  },
                  child: TextField(
                    controller: _fullNameController,
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration(
                      label: 'Họ và tên',
                      hint: 'Nguyễn Văn A',
                      controller: _fullNameController,
                      errorText: _fullNameError,
                      suffixIcon:
                          _fullNameController.text.trim().isNotEmpty &&
                              _fullNameError == null
                          ? const Icon(
                              Icons.check,
                              color: Colors.green,
                              size: 20,
                            )
                          : _fullNameError != null
                          ? const Icon(Icons.close, color: Colors.red, size: 20)
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Email ──────────────────────────────────────────────────
                Focus(
                  onFocusChange: (hasFocus) {
                    if (!hasFocus) _onEmailFocusLost();
                  },
                  child: TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration(
                      label: 'Email',
                      hint: 'example@domain.com',
                      controller: _emailController,
                      errorText: _emailError,
                      suffixIcon: _emailController.text.isNotEmpty
                          ? Icon(
                              _emailError == null ? Icons.check : Icons.close,
                              color: _emailError == null
                                  ? Colors.green
                                  : Colors.red,
                              size: 20,
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Mật khẩu ──────────────────────────────────────────────
                Focus(
                  onFocusChange: (hasFocus) {
                    if (!hasFocus) _onPasswordFocusLost();
                  },
                  child: TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    decoration: _inputDecoration(
                      label: 'Mật khẩu',
                      hint: '••••••••',
                      controller: _passwordController,
                      errorText: _passwordError,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                          size: 20,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // ── Checkbox ───────────────────────────────────────────────
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: _isChecked,
                        onChanged: _onCheckboxChanged,
                        activeColor: const Color(0xFFFF8C42),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Tôi đồng ý với các Điều khoản & Chính sách',
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // ── Nút Đăng Ký ───────────────────────────────────────────
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isFormValid ? _onSubmit : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8C42),
                      disabledBackgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.grey.shade500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: _isFormValid ? 3 : 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Đăng Ký',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        if (!_isFormValid) ...[
                          const SizedBox(width: 8),
                          const Icon(Icons.close, size: 16),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
