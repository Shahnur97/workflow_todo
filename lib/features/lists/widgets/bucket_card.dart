import 'package:flutter/material.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';

class BucketCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final int count;
  final bool selected;
  final bool alert;
  final VoidCallback onTap;

  const BucketCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.selected,
    this.alert = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppColors.chipFill : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: alert ? AppColors.highFill : AppColors.chipFill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: AppColors.amber),
                ),
                const Spacer(),
                Text(
                  '$count',
                  style: AppTextStyle.headlineMd.copyWith(
                    color: alert && count > 0 ? AppColors.highText : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12), // might be changed later
            Text(title, style: AppTextStyle.labelLg),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyle.labelSm.copyWith(
                color: alert ? AppColors.highText : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
