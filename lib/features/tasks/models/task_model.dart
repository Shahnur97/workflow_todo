enum Priority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String notes;
  // final DateTime dueDate;
  final DateTime? dueDate;
  final Priority priority;
  final String category;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Task({
    required this.id,
    required this.title,
    this.notes = "", // required this.notes,
    this.dueDate, // required this.dueDate,
    this.priority = Priority.medium, // required this.priority,
    this.category = "Personal", // required this.category,
    this.isCompleted = false, // required this.isCompleted,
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
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
