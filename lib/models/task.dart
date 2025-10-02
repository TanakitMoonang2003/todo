enum TaskCategory {
  work,
  study,
  personal,
}

extension TaskCategoryExtension on TaskCategory {
  String get value {
    switch (this) {
      case TaskCategory.work:
        return 'Work';
      case TaskCategory.study:
        return 'Study';
      case TaskCategory.personal:
        return 'Personal';
    }
  }

  static TaskCategory fromString(String value) {
    switch (value.toLowerCase()) {
      case 'work':
        return TaskCategory.work;
      case 'study':
        return TaskCategory.study;
      case 'personal':
        return TaskCategory.personal;
      default:
        return TaskCategory.personal;
    }
  }
}

class Task {
  final String id;
  final String title;
  final bool completed;
  final TaskCategory category;
  final DateTime? reminder;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String ownerId;

  Task({
    required this.id,
    required this.title,
    this.completed = false,
    this.category = TaskCategory.personal,
    this.reminder,
    required this.createdAt,
    required this.updatedAt,
    required this.ownerId,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      completed: json['completed'] ?? false,
      category: TaskCategoryExtension.fromString(json['category'] ?? 'personal'),
      reminder: json['reminder'] != null ? DateTime.parse(json['reminder']) : null,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : DateTime.now(),
      ownerId: json['owner'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
      'category': category.value,
      'reminder': reminder?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'owner': ownerId,
    };
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'title': title,
      'category': category.value,
      'reminder': reminder?.toIso8601String(),
    };
  }

  Task copyWith({
    String? id,
    String? title,
    bool? completed,
    TaskCategory? category,
    DateTime? reminder,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? ownerId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      category: category ?? this.category,
      reminder: reminder ?? this.reminder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      ownerId: ownerId ?? this.ownerId,
    );
  }

  @override
  String toString() {
    return 'Task(id: $id, title: $title, completed: $completed, category: ${category.value}, reminder: $reminder)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.completed == completed &&
        other.category == category &&
        other.reminder == reminder &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.ownerId == ownerId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        completed.hashCode ^
        category.hashCode ^
        reminder.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode ^
        ownerId.hashCode;
  }
}
