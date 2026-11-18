enum Priority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String notes;
  final DateTime? dueDate;
  final Priority priority;
  final String category;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isArchived;

  const Task({
    required this.id,
    required this.title,
    this.notes = "",
    this.dueDate,
    this.priority = Priority.medium,
    this.category = "Personal",
    this.isCompleted = false,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Task copyWith({
    String? title,
    String? notes,
    DateTime? dueDate,
    Priority? priority,
    String? category,
    bool? isCompleted,
    bool? isArchived,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'notes': notes,
    'due_date': dueDate?.toIso8601String(),
    'priority': priority.name,
    'category': category,
    'is_completed': isCompleted ? 1 : 0,
    'is_archived' : isArchived ? 1 : 0,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory Task.fromMap(Map<String, Object?> m) => Task(
    id: m['id'] as String,
    title: m['title'] as String,
    notes: m['notes'] as String,
    dueDate: m['due_date'] == null
        ? null
        : DateTime.parse(m['due_date'] as String),
    priority: Priority.values.byName(m['priority'] as String),
    category: m['category'] as String,
    isCompleted: m['is_completed'] == 1,
    isArchived: m['is_archived'] == 1,
    createdAt: DateTime.parse(m['created_at'] as String),
    updatedAt: DateTime.parse(m['updated_at'] as String),
  );
}
