import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_ai_app/core/usecase/usecase.dart';import '../../domain/entities/task.dart';


import '../../domain/usecases/task_usecases.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasksInProjectUseCase getTasksInProjectUseCase;
  final AddTaskUseCase addTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;

  TaskBloc({
    required this.getTasksInProjectUseCase,
    required this.addTaskUseCase,
    required this.updateTaskUseCase,
    required this.deleteTaskUseCase,
  }) : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    final result = await getTasksInProjectUseCase(event.projectId);
    result.fold(
          (failure) => emit(TaskError(failure.message)),
          (tasks) => emit(TaskLoaded(tasks)),
    );
  }

  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    final result = await addTaskUseCase(event.task);
    result.fold(
          (failure) {
        // You could emit a specific state for sync failure here
      },
          (_) => add(LoadTasks(event.task.projectId)),
    );
  }

  Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
    final result = await updateTaskUseCase(event.task);
    result.fold(
          (failure) {
        // Handle error
      },
          (_) => add(LoadTasks(event.task.projectId)),
    );
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    final result = await deleteTaskUseCase(event.taskId);
    result.fold(
          (failure) { /* Handle error if needed */ },
          (_) => add(LoadTasks(event.projectId)), // Reload the list on success
    );
  }
}