import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';

class TaskHeader extends StatelessWidget {
  final String userName;
  final int taskCount;

  const TaskHeader({
    super.key,
    required this.userName,
    required this.taskCount,
  });

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return "Good Morning";
    if (h < 17) return "Good Afternoon";
    return "Good Evening";
  }

  @override
  Widget build(BuildContext context) {
    final date = DateFormat(
      'EEEE, MMM, d',
    ).format(DateTime.now()).toUpperCase();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(date, style: AppTextStyle.labelSm),
        const SizedBox(height: 8),
        Text('$_greeting, $userName', style: AppTextStyle.headlineXl),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(
            style: AppTextStyle.bodyMd.copyWith(
              color: AppColors.textSecondary,
            ), //check it with deleting .copyWith
            children: [
              const TextSpan(text: 'You have '),
              TextSpan(
                text: '$taskCount ${taskCount == 1 ? 'task' : 'tasks'}',
                style: const TextStyle(color: AppColors.primary),
              ),
              const TextSpan(
                text: ' lined up for today, Take it one breath at a time.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
