import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class FocusSessionModel extends Equatable {
  final String id;
  final String userId;
  final String? taskId;
  final String? completedTaskTitle;
  final DateTime startTime;
  final int durationInMinutes;
  final bool isCompleted;

  const FocusSessionModel({
    required this.id,
    required this.userId,
    this.taskId,
    this.completedTaskTitle,
    required this.startTime,
    required this.durationInMinutes,
    this.isCompleted = false,
  });

  factory FocusSessionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FocusSessionModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      taskId: data['taskId'],
      completedTaskTitle: data['completedTaskTitle'],
      startTime: (data['startTime'] as Timestamp).toDate(),
      durationInMinutes: data['durationInMinutes'] ?? 25,
      isCompleted: data['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'taskId': taskId,
      'completedTaskTitle': completedTaskTitle,
      'startTime': Timestamp.fromDate(startTime),
      'durationInMinutes': durationInMinutes,
      'isCompleted': isCompleted,
    };
  }

  DateTime get endTime => startTime.add(Duration(minutes: durationInMinutes));

  @override
  List<Object?> get props => [
        id,
        userId,
        taskId,
        completedTaskTitle,
        startTime,
        durationInMinutes,
        isCompleted,
      ];
}

