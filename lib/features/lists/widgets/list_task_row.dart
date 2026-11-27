import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/task_details/screens/task_detail_screen.dart';
import 'package:workflow_todo/features/tasks/models/priority_style.dart';
import 'package:workflow_todo/features/tasks/models/task_model.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/tag_chips.dart';

class ListTaskRow extends StatelessWidget {
  final Task task;
  const ListTaskRow({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TaskDetailScreen(taskId: task.id),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () =>
                  context.read<TaskProvider>().toggleCompleted(task.id),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.chipFill,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: AppTextStyle.labelLg),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(task.category, style: AppTextStyle.labelSm),
                      if (task.dueDate != null) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.schedule,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('MMM d').format(task.dueDate!),
                          style: AppTextStyle.labelSm,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            TagChips(
              label: task.priority.label,
              fill: task.priority.fill,
              textColor: task.priority.textColor,
            ),
          ],
        ),
      ),
    );
  }
}