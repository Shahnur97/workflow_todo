import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/app_shell/app_shell.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const WorkFlow());
}

class WorkFlow extends StatelessWidget {
  const WorkFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Work Flow",
        theme: AppTheme.light,
        home: const AppShell(),
      ),
    );
  }
}
