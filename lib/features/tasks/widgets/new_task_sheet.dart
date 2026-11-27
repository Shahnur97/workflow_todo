import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import '../models/task_model.dart';

Future<void> showNewTaskSheet(BuildContext context, {DateTime? initialDue}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => NewTaskSheet(initialDue: initialDue),
  );
}

class NewTaskSheet extends StatefulWidget {
  final DateTime? initalDue;
  const NewTaskSheet({super.key, this.initalDue, DateTime? initialDue});

  @override
  State<NewTaskSheet> createState() => NewTaskSheetState();
}

class NewTaskSheetState extends State<NewTaskSheet> {
  final _titleCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  bool _showError = false;

  late DateTime _dueDate;
  Priority _priority = Priority.medium;
  String _category = 'Personal';

  @override
  void initState() {
    super.initState();
    final n = DateTime.now();
    _dueDate = widget.initalDue ?? DateTime(n.year, n.month, n.day, 17, 0);
  }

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
      dueDate: _dueDate,
      priority: _priority,
      category: _category,
    );
    Navigator.pop(context);
  }

  Future<void> _pickDueDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      initialDate: _dueDate,
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueDate),
    );
    if (time == null || !mounted) return;

    setState(() {
      _dueDate = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  String get _dueLabel {
    final isToday = DateUtils.isSameDay(_dueDate, DateTime.now());
    final day = isToday ? 'Today' : DateFormat('MMM d').format(_dueDate);
    return '$day, ${DateFormat('h:mm a').format(_dueDate)}';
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
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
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
                Expanded(
                  child: Text('New Task', style: AppTextStyle.headlineMd),
                ),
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

            const SizedBox(height: 16),
            Text('DUE DATE', style: AppTextStyle.labelSm),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pickDueDate,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.chipFill,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(_dueLabel, style: AppTextStyle.bodyMd),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Text('PRIORITY', style: AppTextStyle.labelSm),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<Priority>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: Priority.low, label: Text('Low')),
                  ButtonSegment(value: Priority.medium, label: Text('Medium')),
                  ButtonSegment(value: Priority.high, label: Text('High')),
                ],
                selected: {_priority},
                onSelectionChanged: (s) => setState(() => _priority = s.first),
              ),
            ),
            const SizedBox(height: 16),

            Text('CATEGORY', style: AppTextStyle.labelSm),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final c in const ['Work', 'Personal'])
                  ChoiceChip(
                    label: Text(c),
                    selected: _category == c,
                    selectedColor: AppColors.ink,
                    showCheckmark: false,
                    labelStyle: AppTextStyle.labelLg.copyWith(
                      color: _category == c ? Colors.white : AppColors.ink,
                    ),
                    onSelected: (_) => setState(() => _category = c),
                  ),
              ],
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
      ),
    );
  }
}
