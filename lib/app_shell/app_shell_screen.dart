import 'package:flutter/material.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'package:workflow_todo/features/tasks/screens/tasks_screen.dart';
import 'package:workflow_todo/features/tasks/widgets/new_task_sheet.dart';
import 'placeholder_screen.dart';
import '../features/lists/screens/lists_screen.dart';

class AppShellScreen extends StatefulWidget {
  const AppShellScreen({super.key});

  @override
  State<AppShellScreen> createState() => _AppShellState();
}

class _AppShellState extends State<AppShellScreen> {
  int _index = 0;

  final _screens = const [
    TaskScreen(),
    ListsScreen(),
    PlaceholderScreen(title: 'Insigths'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _index, children: _screens),
      ),
      floatingActionButton: _index == 0
          ? FloatingActionButton(
            onPressed: () => showNewTaskSheet(context),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.add),
          )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            label: 'Tasks',
          ),
          NavigationDestination(icon: Icon(Icons.folder_open), label: 'Lists'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Insights'),
        ],
      ),
    );
  }
}
