import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_ai_app/core/usecase/usecase.dart';

import '../../domain/entities/project.dart';
import '../../../tasks/domain/usecases/task_usecases.dart';
import '../../domain/entities/project_with_stats.dart';

part 'project_event.dart';
part 'project_state.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  final GetProjectsUseCase getProjectsUseCase;
  final AddProjectUseCase addProjectUseCase;
  final DeleteProjectUseCase deleteProjectUseCase;

  ProjectBloc({
    required this.getProjectsUseCase,
    required this.addProjectUseCase,
    required this.deleteProjectUseCase,
  }) : super(ProjectInitial()) {
    on<LoadProjects>(_onLoadProjects);
    on<AddProject>(_onAddProject);
    on<DeleteProject>(_onDeleteProject);
  }

  Future<void> _onLoadProjects(LoadProjects event, Emitter<ProjectState> emit) async {
    emit(ProjectLoading());
    final result = await getProjectsUseCase();
    result.fold(
          (failure) => emit(ProjectError(failure.message)),
          (projects) => emit(ProjectLoaded(projects)),
    );
  }

  Future<void> _onAddProject(AddProject event, Emitter<ProjectState> emit) async {
    final newProject = Project(name: event.name, createdAt: DateTime.now());
    final result = await addProjectUseCase(newProject);
    result.fold(
          (failure) => emit(ProjectError(failure.message)),
          (_) => add(LoadProjects()), // Reload projects after adding
    );
  }

  Future<void> _onDeleteProject(DeleteProject event, Emitter<ProjectState> emit) async {
    final result = await deleteProjectUseCase(event.projectId);
    result.fold(
          (failure) { /* Handle error */ },
          (_) => add(LoadProjects()), // Reload project list
    );
  }
}