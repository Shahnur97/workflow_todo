import 'package:flutter/material.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';

class TagChips extends StatelessWidget {
  final String label;
  final Color fill;
  final Color textColor;

  const TagChips({
    super.key,
    required this.label,
    required this.fill,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyle.labelSm.copyWith(color: textColor),
      ),
    );
  }
}
