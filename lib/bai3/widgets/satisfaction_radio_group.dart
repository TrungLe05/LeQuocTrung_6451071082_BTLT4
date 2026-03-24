import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SatisfactionRadioGroup extends StatelessWidget {
  final String? selectedValue;
  final String? errorText;
  final ValueChanged<String?> onChanged;

  const SatisfactionRadioGroup({
    super.key,
    required this.selectedValue,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: errorText != null ? AppColors.error : AppColors.divider,
          width: errorText != null ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          ...AppStrings.satisfactionLevels.map((level) {
            final value = level['value'] as String;
            final label = level['label'] as String;
            final icon = level['icon'] as IconData;
            final isLast = AppStrings.satisfactionLevels.last['value'] == value;

            return Column(
              children: [
                RadioListTile<String>(
                  value: value,
                  groupValue: selectedValue,
                  onChanged: onChanged,
                  title: Row(
                    children: [
                      Icon(icon, size: 20, color: AppColors.sectionHeader),
                      const SizedBox(width: 8),
                      Text(
                        label,
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  activeColor: AppColors.primary,
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                if (!isLast)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            );
          }),

        ],
      ),
    );
  }
}