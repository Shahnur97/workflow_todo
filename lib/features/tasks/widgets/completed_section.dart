import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/completed_task.dart';
import 'package:workflow_todo/features/tasks/widgets/tag_chips.dart';

class CompletedSection extends StatefulWidget {
  const CompletedSection({super.key});

  @override
  State<CompletedSection> createState() => _CompletedSectionState();
}

class _CompletedSectionState extends State<CompletedSection> {
  bool _expanded = true;
  @override
  Widget build(BuildContext context) {
    final completed = context.watch<TaskProvider>().completedTasks;
    if (completed.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _expanded = !_expanded),
          child: Row(
            children: [
              Icon(
                _expanded ? Icons.expand_more : Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                'Completed',
                style: AppTextStyle.headlineMd.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 4),
              TagChips(
                label: '${completed.length}',
                fill: AppColors.chipFill,
                textColor: AppColors.primary,
              ),
              const Spacer(),
              Text(_expanded ? "Hide" : "Show", style: AppTextStyle.labelSm),
            ],
          ),
        ),
        if(_expanded) ...[
          const SizedBox(height: 12),
          for(final t in completed) CompletedTask(task: t)
        ]
      ],
    );
  }
}
