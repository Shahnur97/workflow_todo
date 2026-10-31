import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title (${context.watch<TaskProvider>().tasks.length} tasks)',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
 