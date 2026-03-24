

import 'package:btlt6/bai3/utils/constants.dart';
import 'package:btlt6/bai3/utils/validators.dart';
import 'package:btlt6/bai3/widgets/interest_check_box_list.dart';
import 'package:btlt6/bai3/widgets/notes_text_field.dart';
import 'package:btlt6/bai3/widgets/satisfaction_radio_group.dart';
import 'package:btlt6/bai3/widgets/section_header.dart';
import 'package:btlt6/bai3/widgets/submit_button.dart';
import 'package:flutter/material.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  // State variables
  final List<String> _selectedInterests = [];
  String? _selectedSatisfaction;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _toggleInterest(String value) {
    setState(() {
      if (_selectedInterests.contains(value)) {
        _selectedInterests.remove(value);
      } else {
        _selectedInterests.add(value);
      }
    });
  }

  void _onSatisfactionChanged(String? value) {
    setState(() => _selectedSatisfaction = value);
  }

  void _onSubmit() {
    final result = SurveyValidator.validateAll(
      selectedInterests: _selectedInterests,
      selectedSatisfaction: _selectedSatisfaction,
      notes: _notesController.text,
    );

    if (!result.isValid) {
      _showValidationErrorDialog(result);
    } else {
      _showSuccessDialog();
    }
  }

  void _showValidationErrorDialog(SurveyValidationResult result) {
    final errors = [
      if (result.interestError != null) result.interestError!,
      if (result.satisfactionError != null) result.satisfactionError!,
      if (result.notesError != null) result.notesError!,
    ];

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: AppColors.error),
            SizedBox(width: 8),
            Text(
              'Validate',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: errors
              .map(
                (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(color: AppColors.error)),
                      Expanded(
                        child: Text(e, style: const TextStyle(fontSize: 14)),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Đóng', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text(AppStrings.successTitle),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppStrings.successMessage),
            const SizedBox(height: 12),
            Text(
              'Sở thích: ${_selectedInterests.join(', ')}',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            Text(
              'Mức độ hài lòng: $_selectedSatisfaction',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            if (_notesController.text.isNotEmpty)
              Text(
                'Ghi chú: ${_notesController.text}',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _resetForm();
            },
            child: const Text(AppStrings.successButton),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _selectedInterests.clear();
      _selectedSatisfaction = null;
      _notesController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Survey'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Interests Section ──
            const SectionHeader(title: AppStrings.interestsSectionTitle),
            InterestCheckboxList(
              selectedInterests: _selectedInterests,
              onChanged: _toggleInterest,
            ),

            // ── Satisfaction Section ──
            const SectionHeader(title: AppStrings.satisfactionSectionTitle),
            SatisfactionRadioGroup(
              selectedValue: _selectedSatisfaction,
              onChanged: _onSatisfactionChanged,
            ),

            // ── Notes Section ──
            const SectionHeader(title: AppStrings.notesSectionTitle),
            NotesTextField(
              controller: _notesController,
            ),

            // ── Submit Button ──
            SubmitButton(onPressed: _onSubmit),
          ],
        ),
      ),
    );
  }
}