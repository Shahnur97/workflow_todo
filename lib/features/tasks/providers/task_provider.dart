import 'package:flutter/material.dart';
import 'package:workflow_todo/features/tasks/repositories/task_repositories.dart';
import '../models/task_model.dart';
import 'package:uuid/uuid.dart';
import 'dart:async';

enum TaskChips { all, priority, work, personal }

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [];
  final TaskRepository _repo = TaskRepository();
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  TaskProvider() {
    _load();
  }

  Future<void> _load() async {
    _tasks.addAll(await _repo.getAll());
    debugPrint('loaded ${_tasks.length} tasks');
    _isLoading = false;
    notifyListeners();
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
    _repo.update(_tasks[i]);
    notifyListeners();
  }

  Task? taskById(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    return i == -1 ? null : _tasks[i];
  }

  void addTask({
    required String title,
    String notes = "",
    DateTime? dueDate,
    Priority priority = Priority.medium,
    String category = "Personal",
  }) {
    final now = DateTime.now();
    final task = Task(
      id: const Uuid().v4(),
      title: title,
      notes: notes,
      priority: priority,
      category: category,
      dueDate: dueDate,
      createdAt: now,
      updatedAt: now,
    );
    _tasks.add(task);
    _repo.insert(task);
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _repo.delete(id);
    notifyListeners();
  }
}
