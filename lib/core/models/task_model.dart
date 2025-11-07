import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

enum TaskPriority {
  low(1),
  medium(2),
  high(3);

  final int value;
  const TaskPriority(this.value);
}

class TaskModel extends Equatable {
  final String id;
  final String listId;
  final String title;
  final bool isCompleted;
  final DateTime? dueDate;
  final TaskPriority priority;
  final List<String> tags;
  final List<TaskModel> subtasks;
  final DateTime createdAt;
  final DateTime? completedAt;

  const TaskModel({
    required this.id,
    required this.listId,
    required this.title,
    this.isCompleted = false,
    this.dueDate,
    this.priority = TaskPriority.medium,
    this.tags = const [],
    this.subtasks = const [],
    required this.createdAt,
    this.completedAt,
  });

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    // Parse subtasks
    final subtasksList = data['subtasks'] as List<dynamic>?;
    final subtasks = subtasksList?.map((subtask) {
      return TaskModel.fromMap(subtask as Map<String, dynamic>);
    }).toList() ?? [];

    return TaskModel(
      id: doc.id,
      listId: data['listId'] ?? '',
      title: data['title'] ?? '',
      isCompleted: data['isCompleted'] ?? false,
      dueDate: data['dueDate'] != null 
          ? (data['dueDate'] as Timestamp).toDate()
          : null,
      priority: TaskPriority.values.firstWhere(
        (p) => p.value == (data['priority'] ?? 2),
        orElse: () => TaskPriority.medium,
      ),
      tags: List<String>.from(data['tags'] ?? []),
      subtasks: subtasks,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      completedAt: data['completedAt'] != null
          ? (data['completedAt'] as Timestamp).toDate()
          : null,
    );
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] ?? '',
      listId: map['listId'] ?? '',
      title: map['title'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
      dueDate: map['dueDate'] != null
          ? (map['dueDate'] as Timestamp).toDate()
          : null,
      priority: TaskPriority.values.firstWhere(
        (p) => p.value == (map['priority'] ?? 2),
        orElse: () => TaskPriority.medium,
      ),
      tags: List<String>.from(map['tags'] ?? []),
      subtasks: [],
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      completedAt: map['completedAt'] != null
          ? (map['completedAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'listId': listId,
      'title': title,
      'isCompleted': isCompleted,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'priority': priority.value,
      'tags': tags,
      'subtasks': subtasks.map((subtask) => subtask.toFirestore()).toList(),
      'createdAt': Timestamp.fromDate(createdAt),
      'completedAt': completedAt != null ? Timestamp.fromDate(completedAt!) : null,
    };
  }

  TaskModel copyWith({
    String? id,
    String? listId,
    String? title,
    bool? isCompleted,
    DateTime? dueDate,
    TaskPriority? priority,
    List<String>? tags,
    List<TaskModel>? subtasks,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      listId: listId ?? this.listId,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      tags: tags ?? this.tags,
      subtasks: subtasks ?? this.subtasks,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        listId,
        title,
        isCompleted,
        dueDate,
        priority,
        tags,
        subtasks,
        createdAt,
        completedAt,
      ];
}

