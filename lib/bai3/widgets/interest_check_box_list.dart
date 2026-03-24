import 'package:flutter/material.dart';
import '../utils/constants.dart';

class InterestCheckboxList extends StatelessWidget {
  final List<String> selectedInterests;
  final String? errorText;
  final ValueChanged<String> onChanged;

  const InterestCheckboxList({
    super.key,
    required this.selectedInterests,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...AppStrings.interests.map((interest) {
            final value = interest['value'] as String;
            final label = interest['label'] as String;
            final icon = interest['icon'] as IconData;
            final isChecked = selectedInterests.contains(value);

            return Column(
              children: [
                CheckboxListTile(
                  value: isChecked,
                  onChanged: (_) => onChanged(value),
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
                  controlAffinity: ListTileControlAffinity.trailing,
                  activeColor: AppColors.checkboxActive,
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                if (AppStrings.interests.last['value'] != value)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            );
          }),

        ],
      ),
    );
  }
}