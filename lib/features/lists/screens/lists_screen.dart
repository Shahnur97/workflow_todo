import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/core/theme/app_text_style.dart';
import 'package:workflow_todo/features/lists/widgets/list_task_row.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'package:workflow_todo/features/tasks/widgets/new_task_sheet.dart';
import '../widgets/bucket_card.dart';

class ListsScreen extends StatefulWidget {
  const ListsScreen({super.key});

  @override
  State<ListsScreen> createState() => _ListsScreenState();
}

class _ListsScreenState extends State<ListsScreen> {
  Bucket _selected = Bucket.today;

  static const _meta = {
    Bucket.today: (Icons.today, 'Today', 'Scheduled focus'),
    Bucket.week: (Icons.date_range, 'This Week', 'Next 7 days'),
    Bucket.month: (Icons.calendar_month, 'This Month', 'Long-term goals'),
    Bucket.dues: (Icons.notifications_active, 'Dues', 'Requires attention'),
  };

  DateTime _defaultDue(Bucket b) {
    final n = DateTime.now();
    switch (b) {
      case Bucket.today:
      case Bucket.dues:
        return DateTime(n.year, n.month, n.day, 17);
      case Bucket.week:
        return DateTime(n.year, n.month, n.day + 1, 17);
      case Bucket.month:
        return DateTime(n.year, n.month + 1, 0, 17); // last day of this month
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.taskInBucket(_selected);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Text('OVERVIEW & SCHEDULES', style: AppTextStyle.labelSm),
        const SizedBox(height: 4),
        Text('Timeline Buckets', style: AppTextStyle.headlineXl),
        const SizedBox(height: 20),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.15,
          children: [
            for (final b in Bucket.values)
              BucketCard(
                icon: _meta[b]!.$1,
                title: _meta[b]!.$2,
                subtitle: _meta[b]!.$3,
                count: provider.countForBucket(b),
                selected: _selected == b,
                alert: b == Bucket.dues,
                onTap: () => setState(() => _selected = b),
              ),
          ],
        ),
        const SizedBox(height: 20),
        // temporary: replaced by the task list in the next part
        Text('Selected: ...'),
                Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Selected Bucket: ${_meta[_selected]!.$2} '
                '(${tasks.length} ${tasks.length == 1 ? 'task' : 'tasks'})',
                style: AppTextStyle.labelLg,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (tasks.isEmpty)
          Text(
            'Nothing here. Enjoy the calm.',
            style: AppTextStyle.bodyMd.copyWith(color: AppColors.textSecondary),
          ),
        for (final t in tasks) ListTaskRow(task: t),
        if (_selected != Bucket.dues) ...[
          const SizedBox(height: 8),
          Material(
            color: AppColors.chipFill,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () =>
                  showNewTaskSheet(context, initialDue: _defaultDue(_selected)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add, size: 18),
                    const SizedBox(width: 8),
                    Text('Quick task to selected bucket',
                        style: AppTextStyle.labelLg),
                  ],
                ),
              ),
            ),
          ),
        ],
        Text(
          'Selected: ${_meta[_selected]!.$2} '
          '(${provider.countForBucket(_selected)} tasks)',
        ),
      ],
    );
  }
}
