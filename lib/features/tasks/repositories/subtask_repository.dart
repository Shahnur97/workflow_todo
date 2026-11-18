import 'package:flutter/foundation.dart';
import 'package:workflow_todo/core/database/app_database.dart';
import '../models/subtask_model.dart';

class SubtaskRepository {
  Future<List<Subtask>> getForTask(String taskId) async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query(
      'subtasks',
      where: 'task_id = ?',
      whereArgs: [taskId],
      orderBy: 'created_at ASC',
    );
    return rows.map(Subtask.fromMap).toList();
  }

  Future<List<Subtask>> getAll() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('subtasks', orderBy: 'created_at ASC');
    return rows.map(Subtask.fromMap).toList();
  }

  Future<void> insert(Subtask subtask) async {
    final db = await AppDatabase.instance.database;
    await db.insert('subtasks', subtask.toMap());
  }

  Future<void> update(Subtask subtask) async {
    final db = await AppDatabase.instance.database;
    final n = await db.update(
      'subtasks',
      subtask.toMap(),
      where: 'id = ?', //may occur a bug
      whereArgs: [subtask.id],
    );
    debugPrint('subtask update rows: $n');
    debugPrint((await db.query('subtasks')).toString());
  }

  Future<void> delete(String taskId) async {
    final db = await AppDatabase.instance.database;
    await db.delete('subtasks', where: 'id = ?', whereArgs: [taskId]);
  }
}
