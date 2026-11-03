import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';

Future<void> showNewTaskSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const NewTaskSheet(),
  );
}

class NewTaskSheet extends StatefulWidget {
  const NewTaskSheet({super.key});

  @override
  State<NewTaskSheet> createState() => NewTaskSheetState();
}

class NewTaskSheetState extends State<NewTaskSheet> {
  final _titleCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  bool _showError = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _create() {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(() => _showError = true);
      return;
    }
    context.read<TaskProvider>().addTask(
      title: title,
      notes: _noteCtrl.text.trim(),
    );
    Navigator.pop(context);
  }

  InputDecoration _decoration(String hint, {String? error}) {
    return InputDecoration(
      hintText: hint,
      errorText: error,
      filled: true,
      fillColor: AppColors.chipFill,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final created = DateFormat('MMM d').format(DateTime.now());

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        22,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Text('New Task', style: AppTextStyle.headlineMd)),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close),
              ),
            ],
          ),
          Text('Created: Today, $created', style: AppTextStyle.labelSm),
          const SizedBox(height: 20),
          Text('TASK TITLE', style: AppTextStyle.labelSm),
          const SizedBox(height: 8),
          TextField(
            controller: _titleCtrl,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: _decoration(
              'What needs to be done?',
              error: _showError ? 'Please enter a title' : null,
            ),
          ),
          const SizedBox(height: 16),
          Text('NOTES (OPTIONAL)', style: AppTextStyle.labelSm),
          const SizedBox(height: 8),
          TextField(
            controller: _noteCtrl,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: _decoration('Add subtle details, checklist links...'),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _create,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.ink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Create Task'),
            ),
          ),
        ],
      ),
    );
  }
}
