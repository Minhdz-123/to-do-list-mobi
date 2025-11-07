import '../../../../core/models/task_list_model.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/models/focus_session_model.dart';

abstract class TaskRepository {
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

