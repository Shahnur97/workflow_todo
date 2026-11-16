import 'package:workflow_todo/core/database/app_database.dart';
import '../models/task_model.dart';
import 'package:flutter/foundation.dart';

class TaskRepository {
  Future<List<Task>> getAll() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('tasks', orderBy: 'created_at ASC');
    return rows.map(Task.fromMap).toList();
  }

  Future<void> insert(Task task) async {
    final db = await AppDatabase.instance.database;
    await db.insert('tasks', task.toMap());
    debugPrint('inserted ${task.id}');
  }

  Future<void> update(Task task) async {
    final db = await AppDatabase.instance.database;
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await AppDatabase.instance.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
