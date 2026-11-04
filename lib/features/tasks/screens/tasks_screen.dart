import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/completed_section.dart';
import 'package:workflow_todo/features/tasks/widgets/task_card.dart';
import 'package:workflow_todo/features/tasks/widgets/task_chip_bar.dart';
import 'package:workflow_todo/features/tasks/widgets/task_header.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 50),
      children: [
        TaskHeader(userName: 'Niyom', taskCount: provider.activeTasks.length),
        const SizedBox(height: 20),
        const TaskChipBar(),
        const SizedBox(height: 20),
        //temporary: replaced by real task card in 4.4
        Text('Showing ${provider.filteredActiveTasks.length} tasks'),
        Text('Today\'s Tasks', style: AppTextStyle.headlineMd),
        const SizedBox(height: 12),
        if (provider.filteredActiveTasks.isEmpty)
          Text(
            'Nothing here. Enjoy the calm',
            style: AppTextStyle.bodyMd.copyWith(color: AppColors.textSecondary),
          ),
        for (final t in provider.filteredActiveTasks) TaskCard(task: t),
        const SizedBox(height: 24),
        const CompletedSection(),
      ],
    );
  }
}
