import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/models/task_list_model.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/models/focus_session_model.dart';

abstract class TaskRemoteDataSource {
  // Lists
  Future<List<TaskListModel>> getTaskLists(String userId);
  Future<TaskListModel> createTaskList(TaskListModel taskList);
  Future<void> updateTaskList(TaskListModel taskList);
  Future<void> deleteTaskList(String userId, String listId);

  // Tasks
  Stream<List<TaskModel>> watchTasks(String userId, String listId);
  Future<TaskModel> createTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String userId, String listId, String taskId);
  Future<void> toggleTaskCompletion(String userId, String listId, String taskId, bool isCompleted);

  // Focus Sessions
  Future<FocusSessionModel> createFocusSession(FocusSessionModel session);
  Stream<List<FocusSessionModel>> watchFocusSessions(String userId);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  TaskRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseAuth,
  });

  @override
  Future<List<TaskListModel>> getTaskLists(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => TaskListModel.fromFirestore(doc))
        .toList();
  }

  @override
  Future<TaskListModel> createTaskList(TaskListModel taskList) async {
    final docRef = firestore
        .collection('users')
        .doc(taskList.userId)
        .collection('lists')
        .doc();

    final taskListWithId = taskList.copyWith(id: docRef.id);
    await docRef.set(taskListWithId.toFirestore());

    return taskListWithId;
  }

  @override
  Future<void> updateTaskList(TaskListModel taskList) async {
    await firestore
        .collection('users')
        .doc(taskList.userId)
        .collection('lists')
        .doc(taskList.id)
        .update(taskList.toFirestore());
  }

  @override
  Future<void> deleteTaskList(String userId, String listId) async {
    // Delete all tasks in the list first
    final tasksSnapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(listId)
        .collection('tasks')
        .get();

    final batch = firestore.batch();
    for (var doc in tasksSnapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();

    // Delete the list
    await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(listId)
        .delete();
  }

  @override
  Stream<List<TaskModel>> watchTasks(String userId, String listId) {
    return firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(listId)
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    final docRef = firestore
        .collection('users')
        .doc(firebaseAuth.currentUser!.uid)
        .collection('lists')
        .doc(task.listId)
        .collection('tasks')
        .doc();

    final taskWithId = task.copyWith(id: docRef.id);
    await docRef.set(taskWithId.toFirestore());

    return taskWithId;
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    final userId = firebaseAuth.currentUser!.uid;
    await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(task.listId)
        .collection('tasks')
        .doc(task.id)
        .update(task.toFirestore());
  }

  @override
  Future<void> deleteTask(String userId, String listId, String taskId) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(listId)
        .collection('tasks')
        .doc(taskId)
        .delete();
  }

  @override
  Future<void> toggleTaskCompletion(
    String userId,
    String listId,
    String taskId,
    bool isCompleted,
  ) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('lists')
        .doc(listId)
        .collection('tasks')
        .doc(taskId)
        .update({
      'isCompleted': isCompleted,
      'completedAt': isCompleted ? Timestamp.fromDate(DateTime.now()) : null,
    });
  }

  @override
  Future<FocusSessionModel> createFocusSession(FocusSessionModel session) async {
    final docRef = firestore
        .collection('users')
        .doc(session.userId)
        .collection('focus_sessions')
        .doc();

    final sessionWithId = FocusSessionModel(
      id: docRef.id,
      userId: session.userId,
      taskId: session.taskId,
      completedTaskTitle: session.completedTaskTitle,
      startTime: session.startTime,
      durationInMinutes: session.durationInMinutes,
      isCompleted: session.isCompleted,
    );

    await docRef.set(sessionWithId.toFirestore());
    return sessionWithId;
  }

  @override
  Stream<List<FocusSessionModel>> watchFocusSessions(String userId) {
    return firestore
        .collection('users')
        .doc(userId)
        .collection('focus_sessions')
        .orderBy('startTime', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => FocusSessionModel.fromFirestore(doc))
            .toList());
  }
}

