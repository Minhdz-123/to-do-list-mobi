import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/models/task_list_model.dart';
import '../../../../core/models/task_model.dart';
import '../../domain/repositories/task_repository.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository taskRepository;
  final FirebaseAuth firebaseAuth;

  TaskBloc({
    required this.taskRepository,
    required this.firebaseAuth,
  }) : super(TaskInitial()) {
    on<LoadTaskLists>(_onLoadTaskLists);
    on<CreateTaskList>(_onCreateTaskList);
    on<UpdateTaskList>(_onUpdateTaskList);
    on<DeleteTaskList>(_onDeleteTaskList);
    on<LoadTasks>(_onLoadTasks);
    on<CreateTask>(_onCreateTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
  }

  Future<void> _onLoadTaskLists(
    LoadTaskLists event,
    Emitter<TaskState> emit,
  ) async {
    emit(TaskLoading());
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      final taskLists = await taskRepository.getTaskLists(userId);
      emit(TaskListsLoaded(taskLists));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onCreateTaskList(
    CreateTaskList event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      final taskList = TaskListModel(
        id: '',
        userId: userId,
        name: event.name,
        color: event.color,
        createdAt: DateTime.now(),
      );

      await taskRepository.createTaskList(taskList);
      add(LoadTaskLists());
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onUpdateTaskList(
    UpdateTaskList event,
    Emitter<TaskState> emit,
  ) async {
    try {
      await taskRepository.updateTaskList(event.taskList);
      add(LoadTaskLists());
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onDeleteTaskList(
    DeleteTaskList event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      await taskRepository.deleteTaskList(userId, event.listId);
      add(LoadTaskLists());
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onLoadTasks(
    LoadTasks event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      await emit.forEach(
        taskRepository.watchTasks(userId, event.listId),
        onData: (tasks) => TasksLoaded(tasks, event.listId),
        onError: (error, stackTrace) => TaskError(error.toString()),
      );
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onCreateTask(
    CreateTask event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      final task = TaskModel(
        id: '',
        listId: event.listId,
        title: event.title,
        priority: event.priority,
        dueDate: event.dueDate,
        createdAt: DateTime.now(),
      );

      await taskRepository.createTask(task);
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onUpdateTask(
    UpdateTask event,
    Emitter<TaskState> emit,
  ) async {
    try {
      await taskRepository.updateTask(event.task);
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onDeleteTask(
    DeleteTask event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      await taskRepository.deleteTask(userId, event.listId, event.taskId);
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletion event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final userId = firebaseAuth.currentUser?.uid;
      if (userId == null) {
        emit(TaskError('User not authenticated'));
        return;
      }

      await taskRepository.toggleTaskCompletion(
        userId,
        event.listId,
        event.taskId,
        event.isCompleted,
      );
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }
}

