import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PersonalInfoForm extends StatefulWidget {
  const PersonalInfoForm({super.key});

  @override
  State<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends State<PersonalInfoForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  String? _nameError;
  String? _ageError;
  bool _nameTouched = false;
  bool _ageTouched = false;

  String? _selectedGender = 'Nam';
  String _maritalStatus = 'Kết hôn';
  double _income = 15;

  final List<String> _genderOptions = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalOptions = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
    _ageController.addListener(_onAgeChanged);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  String? _validateName(String value) {
    if (value.trim().isEmpty) return 'Vui lòng nhập tên của bạn';
    return null;
  }

  String? _validateAge(String value) {
    if (value.trim().isEmpty) return 'Vui lòng nhập tuổi';
    final age = int.tryParse(value.trim());
    if (age == null) return 'Tuổi phải là số nguyên';
    if (age <= 0) return 'Tuổi phải > 0';
    return null;
  }

  void _onNameChanged() {
    if (!_nameTouched) return;
    setState(() => _nameError = _validateName(_nameController.text));
  }

  void _onAgeChanged() {
    if (!_ageTouched) return;
    setState(() => _ageError = _validateAge(_ageController.text));
  }

  void _onNameFocusLost() {
    if (_nameTouched) return;
    _nameTouched = true;
    setState(() => _nameError = _validateName(_nameController.text));
  }

  void _onAgeFocusLost() {
    if (_ageTouched) return;
    _ageTouched = true;
    setState(() => _ageError = _validateAge(_ageController.text));
  }

  void _onSubmit() {
    _nameTouched = true;
    _ageTouched = true;
    setState(() {
      _nameError = _validateName(_nameController.text);
      _ageError = _validateAge(_ageController.text);
    });

    final isValid = _nameError == null && _ageError == null;
    if (!isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đã lưu: ${_nameController.text}, ${_ageController.text} tuổi, '
          '$_selectedGender, $_maritalStatus, '
          '${_income.toStringAsFixed(0)} tr VND',
        ),
        backgroundColor: const Color(0xFF37474F),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required String hint,
    String? errorText,
  }) {
    final hasError = errorText != null;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: errorText,
      labelStyle: TextStyle(
        color: hasError ? Colors.red : Colors.grey.shade600,
        fontSize: 13,
      ),
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: hasError ? Colors.red : Colors.grey.shade400,
          width: 1.2,
        ),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: hasError ? Colors.red : const Color(0xFF37474F),
          width: 2,
        ),
      ),
      errorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 1.2),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionLabel(label: 'Họ và tên'),
          Focus(
            onFocusChange: (hasFocus) {
              if (!hasFocus) _onNameFocusLost();
            },
            child: TextField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: _fieldDecoration(
                label: '',
                hint: 'Nhập tên của bạn',
                errorText: _nameError,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _SectionLabel(label: 'Tuổi'),
          Focus(
            onFocusChange: (hasFocus) {
              if (!hasFocus) _onAgeFocusLost();
            },
            child: TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.next,
              decoration: _fieldDecoration(
                label: '',
                hint: 'Nhập tuổi của bạn',
                errorText: _ageError,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _SectionLabel(label: 'Giới tính'),
          DropdownButtonFormField<String>(
            value: _selectedGender,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
              enabledBorder: UnderlineInputBorder(
                borderSide:
                    BorderSide(color: Colors.grey.shade400, width: 1.2),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide:
                    BorderSide(color: Color(0xFF37474F), width: 2),
              ),
            ),
            style: const TextStyle(color: Colors.black87, fontSize: 14),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
            items: _genderOptions
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (val) => setState(() => _selectedGender = val),
          ),
          const SizedBox(height: 24),

          // ── Tình trạng hôn nhân ──────────────────────────────────────────
          _SectionLabel(label: 'Tình trạng hôn nhân'),
          ..._maritalOptions.map(
            (option) => RadioListTile<String>(
              value: option,
              groupValue: _maritalStatus,
              onChanged: (val) =>
                  setState(() => _maritalStatus = val ?? _maritalStatus),
              title: Text(option,
                  style: const TextStyle(fontSize: 14, color: Colors.black87)),
              activeColor: const Color(0xFF37474F),
              contentPadding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
            ),
          ),
          const SizedBox(height: 16),

          // ── Mức thu nhập ─────────────────────────────────────────────────
          _SectionLabel(label: 'Mức thu nhập'),
          const SizedBox(height: 4),
          Text(
            'Mức: ${_income.toStringAsFixed(0)} tr VND',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          Slider(
            value: _income,
            min: 0,
            max: 30,
            divisions: 30,
            activeColor: const Color(0xFF37474F),
            inactiveColor: Colors.grey.shade300,
            onChanged: (val) => setState(() => _income = val),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _SliderTick(label: '0\ntr VND'),
                _SliderTick(label: '10\ntr VND'),
                _SliderTick(label: '20\ntr VND'),
                _SliderTick(label: '30\ntr VND'),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // ── Nút lưu ──────────────────────────────────────────────────────
          SizedBox(
            height: 50,
            child: ElevatedButton.icon(
              onPressed: _onSubmit,
              icon: const Icon(Icons.save, size: 18),
              label: const Text(
                'Lưu thông tin',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF37474F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helper widgets ───────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}

class _SliderTick extends StatelessWidget {
  final String label;
  const _SliderTick({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
    );
  }
}