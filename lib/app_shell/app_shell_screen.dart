import 'package:flutter/material.dart';
import 'package:workflow_todo/features/tasks/screens/tasks_screen.dart';
import 'placeholder_screen.dart';

class AppShellScreen extends StatefulWidget {
  const AppShellScreen({super.key});

  @override
  State<AppShellScreen> createState() => _AppShellState();
}

class _AppShellState extends State<AppShellScreen> {
  int _index = 0;

  final _screens = const [
    TaskScreen(),
    PlaceholderScreen(title: 'Lists'),
    PlaceholderScreen(title: 'Insigths'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _index, children: _screens),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.folder_open), label: 'Lists'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Insights')
        ],
      ),
    );
  }
}
