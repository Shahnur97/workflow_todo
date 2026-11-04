import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workflow_todo/app_shell/app_shell_screen.dart';
import 'package:workflow_todo/core/database/app_database.dart';
import 'package:workflow_todo/features/tasks/providers/task_provider.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await AppDatabase.instance.database;
  debugPrint('DB opened at: ${db.path}');
  runApp(const WorkFlow()); // keep whatever runApp line you already have
}

class WorkFlow extends StatelessWidget {
  const WorkFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: AppShellScreen(),
      ),
    );
  }
}
