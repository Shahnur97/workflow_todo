import 'package:flutter/material.dart';
import 'placeholder_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  final _screens = const [
    PlaceholderScreen(title: 'Tasks'),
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
