import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF2196F3);
  static const error = Color(0xFFD32F2F);
  static const sectionHeader = Colors.black;
  static const divider = Color(0xFFE0E0E0);
  static const checkboxActive = Color(0xFF2196F3);
}

class AppStrings {
  static const interestsSectionTitle = 'SỞ THÍCH (INTERESTS)';
  static const satisfactionSectionTitle =
      'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)';
  static const notesSectionTitle = 'GHI CHÚ THÊM (ADDITIONAL NOTES)';

  static const List<Map<String, dynamic>> interests = [
    {
      'label': 'Phim ảnh (Movies)',
      'value': 'movies',
      'icon': Icons.movie_outlined,
    },
    {
      'label': 'Thể thao (Sports)',
      'value': 'sports',
      'icon': Icons.sports_basketball_outlined,
    },
    {
      'label': 'Âm nhạc (Music)',
      'value': 'music',
      'icon': Icons.music_note_outlined,
    },
    {
      'label': 'Du lịch (Travel)',
      'value': 'travel',
      'icon': Icons.luggage_outlined,
    },
  ];

  static const List<Map<String, dynamic>> satisfactionLevels = [
    {
      'label': 'Hài lòng (Satisfied)',
      'value': 'satisfied',
      'icon': Icons.sentiment_satisfied_outlined,
    },
    {
      'label': 'Bình thường (Neutral)',
      'value': 'neutral',
      'icon': Icons.sentiment_neutral_outlined,
    },
    {
      'label': 'Chưa hài lòng (Unsatisfied)',
      'value': 'unsatisfied',
      'icon': Icons.sentiment_dissatisfied_outlined,
    },
  ];

  static const submitButton = 'Gửi Khảo Sát';
  static const notesHint = 'Ghi chú thêm...';
  static const validateLabel = 'Validate';
  static const successTitle = 'Gửi thành công!';
  static const successMessage = 'Cảm ơn bạn đã hoàn thành khảo sát.';
  static const successButton = 'Đóng';
}
