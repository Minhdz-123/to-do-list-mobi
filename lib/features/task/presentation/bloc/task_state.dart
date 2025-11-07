part of 'task_bloc.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskListsLoaded extends TaskState {
  final List<TaskListModel> taskLists;

  const TaskListsLoaded(this.taskLists);

  @override
  List<Object> get props => [taskLists];
}

class TasksLoaded extends TaskState {
  final List<TaskModel> tasks;
  final String listId;

  const TasksLoaded(this.tasks, this.listId);

  @override
  List<Object> get props => [tasks, listId];
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  List<Object> get props => [message];
}

