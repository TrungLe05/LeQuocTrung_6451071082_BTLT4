class SurveyValidator {
  /// Validate that at least one interest checkbox is selected
  static String? validateInterests(List<String> selectedInterests) {
    if (selectedInterests.isEmpty) {
      return 'Bạn phải chọn ít nhất 1 sở thích';
    }
    return null;
  }

  static String? validateSatisfaction(String? selectedSatisfaction) {
    if (selectedSatisfaction == null || selectedSatisfaction.isEmpty) {
      return 'Vui lòng chọn mức độ hài lòng';
    }
    return null;
  }

  static String? validateNotes(String? notes) {
    if (notes != null && notes.length > 500) {
      return 'Ghi chú không được vượt quá 500 ký tự';
    }
    return null;
  }

  /// Validate the entire survey form
  static SurveyValidationResult validateAll({
    required List<String> selectedInterests,
    required String? selectedSatisfaction,
    String? notes,
  }) {
    final interestError = validateInterests(selectedInterests);
    final satisfactionError = validateSatisfaction(selectedSatisfaction);
    final notesError = validateNotes(notes);

    return SurveyValidationResult(
      interestError: interestError,
      satisfactionError: satisfactionError,
      notesError: notesError,
      isValid: interestError == null && satisfactionError == null && notesError == null,
    );
  }
}

class SurveyValidationResult {
  final String? interestError;
  final String? satisfactionError;
  final String? notesError;
  final bool isValid;

  const SurveyValidationResult({
    this.interestError,
    this.satisfactionError,
    this.notesError,
    required this.isValid,
  });
}