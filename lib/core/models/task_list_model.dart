import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class TaskListModel extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String color; // Hex color code
  final DateTime createdAt;

  const TaskListModel({
    required this.id,
    required this.userId,
    required this.name,
    this.color = '#6750A4',
    required this.createdAt,
  });

  factory TaskListModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskListModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      color: data['color'] ?? '#6750A4',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'color': color,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  TaskListModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? color,
    DateTime? createdAt,
  }) {
    return TaskListModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, userId, name, color, createdAt];
}

