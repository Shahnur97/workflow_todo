class Subtask {
  final String id;
  final String taskId;
  final String title;
  final bool isDone;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Subtask({
    required this.id,
    required this.taskId,
    required this.title,
    this.isDone = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Subtask copyWith({String? title, bool? isDone}) {
    return Subtask(
      id: id,
      taskId: taskId,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'task_id': taskId,
    'title': title,
    'is_done': isDone ? 1 : 0,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory Subtask.fromMap(Map<String, Object?> m) => Subtask(
    id: m['id'] as String,
    taskId: m['task_id'] as String,
    title: m['title'] as String,
    isDone: m['is_done'] == 1,
    createdAt: DateTime.parse(m['created_at'] as String),
    updatedAt: DateTime.parse(m['updated_at'] as String),
  );
}
