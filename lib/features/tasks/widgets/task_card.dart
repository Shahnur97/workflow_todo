import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/task_details/screens/task_detail_screen.dart';
import 'package:workflow_todo/features/tasks/models/task_model.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/tag_chips.dart';
import '../models/priority_style.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  // String get _priorityLabel => switch (task.priority) {
  //   Priority.high => "High",
  //   Priority.medium => "Medium",
  //   Priority.low => "Low",
  // };

  // Color get _priorityFill => switch (task.priority) {
  //   Priority.high => AppColors.highFill,
  //   Priority.medium => AppColors.mediumFill,
  //   Priority.low => AppColors.lowFill,
  // };

  // Color get _priorityText => switch (task.priority) {
  //   Priority.high => AppColors.highText,
  //   Priority.medium => AppColors.mediumText,
  //   Priority.low => AppColors.lowText,
  // };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F172A),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => context.read<TaskProvider>().toggleCompleted(task.id),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.chipFill,
                border: Border.all(color: AppColors.border),
              ),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: AppTextStyle.labelLg),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      TagChips(
                        label: task.priority.label,
                        fill: task.priority.fill,
                        textColor: task.priority.textColor,
                      ),
                      const SizedBox(width: 6),
                      TagChips(
                        label: task.category,
                        fill: AppColors.chipFill,
                        textColor: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (task.dueDate != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.schedule,
                  size: 14,
                  color: AppColors.textSecondary,
                ),
                Text(
                  DateFormat('h:mm:a').format(task.dueDate!),
                  style: AppTextStyle.labelSm,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
