import '../../../../core/models/task_list_model.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/models/focus_session_model.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<TaskListModel>> getTaskLists(String userId) async {
    return await remoteDataSource.getTaskLists(userId);
  }

  @override
  Future<TaskListModel> createTaskList(TaskListModel taskList) async {
    return await remoteDataSource.createTaskList(taskList);
  }

  @override
  Future<void> updateTaskList(TaskListModel taskList) async {
    await remoteDataSource.updateTaskList(taskList);
  }

  @override
  Future<void> deleteTaskList(String userId, String listId) async {
    await remoteDataSource.deleteTaskList(userId, listId);
  }

  @override
  Stream<List<TaskModel>> watchTasks(String userId, String listId) {
    return remoteDataSource.watchTasks(userId, listId);
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    return await remoteDataSource.createTask(task);
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    await remoteDataSource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String userId, String listId, String taskId) async {
    await remoteDataSource.deleteTask(userId, listId, taskId);
  }

  @override
  Future<void> toggleTaskCompletion(
    String userId,
    String listId,
    String taskId,
    bool isCompleted,
  ) async {
    await remoteDataSource.toggleTaskCompletion(userId, listId, taskId, isCompleted);
  }

  @override
  Future<FocusSessionModel> createFocusSession(FocusSessionModel session) async {
    return await remoteDataSource.createFocusSession(session);
  }

  @override
  Stream<List<FocusSessionModel>> watchFocusSessions(String userId) {
    return remoteDataSource.watchFocusSessions(userId);
  }
}

