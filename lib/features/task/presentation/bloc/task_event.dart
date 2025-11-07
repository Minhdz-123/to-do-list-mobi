part of 'task_bloc.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTaskLists extends TaskEvent {
  const LoadTaskLists();
}

class CreateTaskList extends TaskEvent {
  final String name;
  final String color;

  const CreateTaskList({
    required this.name,
    this.color = '#6750A4',
  });

  @override
  List<Object> get props => [name, color];
}

class UpdateTaskList extends TaskEvent {
  final TaskListModel taskList;

  const UpdateTaskList(this.taskList);

  @override
  List<Object> get props => [taskList];
}

class DeleteTaskList extends TaskEvent {
  final String listId;

  const DeleteTaskList(this.listId);

  @override
  List<Object> get props => [listId];
}

class LoadTasks extends TaskEvent {
  final String listId;

  const LoadTasks(this.listId);

  @override
  List<Object> get props => [listId];
}

class CreateTask extends TaskEvent {
  final String listId;
  final String title;
  final TaskPriority priority;
  final DateTime? dueDate;

  const CreateTask({
    required this.listId,
    required this.title,
    this.priority = TaskPriority.medium,
    this.dueDate,
  });

  @override
  List<Object?> get props => [listId, title, priority, dueDate];
}

class UpdateTask extends TaskEvent {
  final TaskModel task;

  const UpdateTask(this.task);

  @override
  List<Object> get props => [task];
}

class DeleteTask extends TaskEvent {
  final String listId;
  final String taskId;

  const DeleteTask({
    required this.listId,
    required this.taskId,
  });

  @override
  List<Object> get props => [listId, taskId];
}

class ToggleTaskCompletion extends TaskEvent {
  final String listId;
  final String taskId;
  final bool isCompleted;

  const ToggleTaskCompletion({
    required this.listId,
    required this.taskId,
    required this.isCompleted,
  });

  @override
  List<Object> get props => [listId, taskId, isCompleted];
}

