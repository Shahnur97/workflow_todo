import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  TaskProvider() {
    _tasks.addAll(_sampleTasks());
  }

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get activeTasks =>
      _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks =>
      _tasks.where((t) => t.isCompleted).toList();

  void toggleCompleted(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _tasks[i] = _tasks[i].copyWith(isCompleted: !_tasks[i].isCompleted);
    notifyListeners();
  }

  static List<Task> _sampleTasks() {
    final now = DateTime.now();
    DateTime today(int h, int m) => DateTime(now.year, now.month, now.day, h, m);

    return [
      Task(
        id: '1',
        title: 'Finalize Q4 Product Roadmap',
        priority: Priority.high,
        category: 'Work',
        dueDate: today(10, 30),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: '2',
        title: 'Review mobile wireframes with Elena',
        priority: Priority.medium,
        category: 'Work',
        dueDate: today(14, 0),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: '3',
        title: 'Pick up dry cleaning & groceries',
        priority: Priority.low,
        category: 'Personal',
        dueDate: today(17, 0),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: '4',
        title: 'Submit design system audit',
        priority: Priority.medium,
        category: 'Work',
        dueDate: today(8, 45),
        isCompleted: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}