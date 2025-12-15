enum TaskPriority { low, medium, high }

enum TaskCategory { personal, work, shopping, health, other }

class Task {
  final String id;
  final String title;
  final String description;
  final TaskPriority priority;
  final TaskCategory category;
  bool isCompleted;
  final DateTime createdAt;
  DateTime? completedAt;
  DateTime? dueDate;
  bool hasReminder;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    this.category = TaskCategory.personal,
    this.isCompleted = false,
    required this.createdAt,
    this.completedAt,
    this.dueDate,
    this.hasReminder = false,
  });

  // Convert Task to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority.toString(),
      'category': category.toString(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'hasReminder': hasReminder,
    };
  }

  // Create Task from JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      priority: TaskPriority.values.firstWhere(
        (e) => e.toString() == json['priority'],
        orElse: () => TaskPriority.medium,
      ),
      category: json['category'] != null
          ? TaskCategory.values.firstWhere(
              (e) => e.toString() == json['category'],
              orElse: () => TaskCategory.personal,
            )
          : TaskCategory.personal,
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      hasReminder: json['hasReminder'] as bool? ?? false,
    );
  }

  // Copy with method for creating modified copies
  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskPriority? priority,
    TaskCategory? category,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
    DateTime? dueDate,
    bool? hasReminder,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      dueDate: dueDate ?? this.dueDate,
      hasReminder: hasReminder ?? this.hasReminder,
    );
  }
}
