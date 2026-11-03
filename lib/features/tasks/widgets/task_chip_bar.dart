import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';

import '../../../core/theme/app_colors.dart';

class TaskChipBar extends StatelessWidget {
  const TaskChipBar({super.key});

  static const _labels = {
    TaskChips.all: 'All',
    TaskChips.work: 'Work',
    TaskChips.priority: 'Priority',
    TaskChips.personal: 'Personal',
  };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final f in TaskChips.values)
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: _FilterChip(
                label: _labels[f]!,
                count: provider.countFor(f),
                selected: provider.filter == f,
                onTap:()=> provider.setFilter(f),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.chipFill,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTextStyle.labelLg.copyWith(
                color: selected ? Colors.white : AppColors.ink,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$count',
              style: AppTextStyle.labelSm.copyWith(
                color: selected ? Colors.white70 : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
