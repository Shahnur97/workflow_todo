import 'package:flutter/material.dart';
import 'package:workflow_todo/features/tasks/models/subtask_model.dart';
import 'package:workflow_todo/features/tasks/repositories/subtask_repository.dart';
import 'package:workflow_todo/features/tasks/repositories/task_repositories.dart';
import '../models/task_model.dart';
import 'package:uuid/uuid.dart';
import 'dart:async';

enum TaskChips { all, priority, work, personal } //Claude says it TaskFilter

enum Bucket { today, week, month, dues }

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
    for (final s in await _subRepo.getAll()) {
      _subtasks.putIfAbsent(s.taskId, () => []).add(s);
    }
    debugPrint('loaded ${_tasks.length} tasks');
    _isLoading = false;
    notifyListeners();
  }

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get activeTasks =>
      _tasks.where((t) => !t.isCompleted && !t.isArchived).toList();
  List<Task> get completedTasks =>
      _tasks.where((t) => t.isCompleted && !t.isArchived).toList();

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
    _subtasks.remove(id);
    notifyListeners();
  }

  void archivedTask(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _tasks[i] = _tasks[i].copyWith(isArchived: true);
    _repo.update(_tasks[i]);
    notifyListeners();
  }

  final SubtaskRepository _subRepo = SubtaskRepository();
  final Map<String, List<Subtask>> _subtasks = {};
  List<Subtask> subtasksFor(String taskId) =>
      List.unmodifiable(_subtasks[taskId] ?? const []);

  void addSubtask(String taskId, String title) {
    final now = DateTime.now();
    final s = Subtask(
      id: const Uuid().v4(),
      taskId: taskId,
      title: title,
      createdAt: now,
      updatedAt: now,
    );
    _subtasks.putIfAbsent(taskId, () => []).add(s);
    _subRepo.insert(s);
    notifyListeners();
  }

  void toggleSubtask(String taskId, String subtaskId) {
    final list = _subtasks[taskId];
    if (list == null) return;
    final i = list.indexWhere((s) => s.id == subtaskId);
    if (i == -1) return;
    list[i] = list[i].copyWith(isDone: !list[i].isDone);
    _subRepo.update(list[i]);
    notifyListeners();
  }

  // for List screen....................
  bool _inBucket(Task t, Bucket bucket) {
    final due = t.dueDate;
    if (due == null) return false;

    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);

    switch (bucket) {
      case Bucket.today:
        return due.year == now.year &&
            due.month == now.month &&
            due.day == due.day;
      case Bucket.week:
        final end = DateTime(now.year, now.month, now.day + 7);
        return !due.isBefore(startOfToday) && due.isBefore(end);
      case Bucket.month:
        final endMonth = DateTime(now.year, now.month, now.day + 30);
        return !due.isBefore(startOfToday) && due.isBefore(endMonth);
      case Bucket.dues:
        return due.isBefore(now);
    }
  }

  int countForBucket(Bucket bucket) =>
      activeTasks.where((t) => _inBucket(t, bucket)).length;

  List<Task> taskInBucket(Bucket bucket) =>
      activeTasks.where((t) => _inBucket(t, bucket)).toList()
        ..sort((x, y) => x.dueDate!.compareTo(y.dueDate!));
}
