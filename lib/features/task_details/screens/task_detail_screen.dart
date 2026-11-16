import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/models/priority_style.dart';
import 'package:workflow_todo/features/tasks/models/task_model.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/tag_chips.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TaskProvider>().taskById(taskId);

    if (task == null) {
      return Scaffold(body: Center(child: Text('Task not found!')));
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.card,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new),
          color: Colors.black,
        ),
        title: Text('Task Detail', style: AppTextStyle.headlineMd),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Text(task.category.toUpperCase(), style: AppTextStyle.labelSm),
          const SizedBox(height: 12),
          _MainCard(task: task),
          const SizedBox(height: 20),
          _ActionButtons(task: task,),
        ],
      ),
    );
  }
}

class _MainCard extends StatelessWidget {
  final Task task;
  const _MainCard({required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () =>
                    context.read<TaskProvider>().toggleCompleted(task.id),
                child: Icon(
                  task.isCompleted ? Icons.check_circle : Icons.circle_outlined,
                  color: task.isCompleted
                      ? AppColors.primary
                      : AppColors.textSubtle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  task.title,
                  style: AppTextStyle.headlineMd.copyWith(
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (task.notes.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.chipFill,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(task.notes, style: AppTextStyle.bodyMd),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (task.dueDate != null)
                TagChips(
                  label: DateFormat('MMM d, y ~ h:mm a').format(task.dueDate!),
                  fill: AppColors.chipFill,
                  textColor: AppColors.primary,
                ),
              TagChips(
                label: task.priority.label,
                fill: task.priority.fill,
                textColor: task.priority.textColor,
              ),
              TagChips(
                label: 'Created ${DateFormat('MMM d').format(task.createdAt)}',
                fill: AppColors.lowFill,
                textColor: AppColors.lowText,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final Task task;
  const _ActionButtons({required this.task});

  Future<void> _confirmDelete(BuildContext context) async {
    final provider = context.read<TaskProvider>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete task?'),
        content: const Text('This can not be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.highText),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    Navigator.pop(context);
    provider.deleteTask(task.id);
  }

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: () =>
                context.read<TaskProvider>().toggleCompleted(task.id),
            icon: Icon(
              task.isCompleted ? Icons.undo : Icons.check_circle_outline,
            ),
            label: Text(
              task.isCompleted ? 'Mark Incompleted' : 'Mark Completed',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.ink,
              shape: shape,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: null, //wired up in the next part
                icon: const Icon(Icons.archive_outlined),
                label: const Text('Archive'),
                style: OutlinedButton.styleFrom(
                  maximumSize: Size.fromHeight(48),
                  shape: shape,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _confirmDelete(context),
                icon: Icon(Icons.delete_outline, color: AppColors.highText),
                label: const Text(
                  'Delete',
                  style: TextStyle(color: AppColors.highText),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size.fromHeight(48),
                  shape: shape,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
