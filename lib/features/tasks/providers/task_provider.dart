import 'package:flutter/material.dart';
import '../models/task_model.dart';
import 'package:uuid/uuid.dart';

enum TaskChips { all, priority, work, personal }

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [];

  TaskProvider() {
    _tasks.addAll(_sampletasks());
  }

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get activeTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  TaskChips _filter = TaskChips.all;
  TaskChips get filter => _filter;

  void setFilter(TaskChips f) {
    _filter = f;
    notifyListeners();
  }

  bool _matches(Task t, TaskChips f) {
    switch (f) {
      case TaskChips.all:
        return true;
      case TaskChips.work:
        return t.category == "Work";
      case TaskChips.priority:
        return t.priority == Priority.high;
      case TaskChips.personal:
        return t.category == "Personal";
    }
  }

  int countFor(TaskChips f) => activeTasks.where((t) => _matches(t, f)).length;
  List<Task> get filteredActiveTasks =>
      activeTasks.where((t) => _matches(t, _filter)).toList();

  void toggleCompleted(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _tasks[i] = _tasks[i].copyWith(isCompleted: !_tasks[i].isCompleted);
    notifyListeners();
  }

  void addTask({
    required String title,
    String notes = "",
    DateTime? dueDate,
    Priority priority = Priority.medium,
    String category = "Personal",
  }) {
    final now = DateTime.now();
    _tasks.add(
      Task(
        id: const Uuid().v4(),
        title: title,
        notes: notes,
        category: category,
        createdAt: now,
        updatedAt: now,
      ),
    );
    notifyListeners();
  }

  static List<Task> _sampletasks() {
    final now = DateTime.now();
    DateTime today(int h, int m) =>
        DateTime(now.year, now.month, now.day, h, m);

    return [
      Task(
        id: "1",
        title: "Finalize Q4 Product Roadmap",
        priority: Priority.high,
        category: "Work",
        dueDate: today(10, 30),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: "2",
        title: "Review mobile wireframes with Elena",
        priority: Priority.medium,
        category: "Work",
        dueDate: today(14, 0),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: "3",
        title: "Pick up dry cleaning & groceries",
        priority: Priority.low,
        category: "Personal",
        dueDate: today(17, 0),
        createdAt: now,
        updatedAt: now,
      ),
      Task(
        id: "4",
        title: "Submit design system audit",
        priority: Priority.medium,
        category: "Work",
        dueDate: today(8, 45),
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
