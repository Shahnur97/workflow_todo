import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/task_details/screens/task_detail_screen.dart';
import 'package:workflow_todo/features/tasks/models/task_model.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';

class CompletedTask extends StatelessWidget {
  final Task task;
  const CompletedTask({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.chipFill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<TaskProvider>().toggleCompleted(task.id),
            child: const Icon(
              Icons.check_circle,
              size: 24,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TaskDetailScreen(taskId: task.id),
                ),
              ),
              child: Text(
                task.title,
                style: AppTextStyle.bodyMd.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: AppColors.textSubtle,
                ),
              ),
            ),
          ),
          Text(
            DateFormat('h:mm a').format(task.updatedAt),
            style: AppTextStyle.labelSm,
          ),
        ],
      ),
    );
  }
}
