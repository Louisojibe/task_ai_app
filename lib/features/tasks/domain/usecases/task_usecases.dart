import '../../../../core/errors/failures/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../projects/domain/entities/project.dart';
import '../../../projects/domain/entities/project_with_stats.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetProjectsUseCase implements UseCaseWithoutParams<List<ProjectWithStats>> {
  final TaskRepository repository;
  GetProjectsUseCase(this.repository);

  @override
  Future<Result<Failure, List<ProjectWithStats>>> call() => repository.getProjectsWithStats();
}

class AddProjectUseCase implements UseCase<void, Project> {
  final TaskRepository repository;
  AddProjectUseCase(this.repository);
  @override
  Future<Result<Failure, void>> call(Project params) => repository.addProject(params);
}

// Task Use Cases
class GetTasksInProjectUseCase implements UseCase<List<Task>, int> {
  final TaskRepository repository;
  GetTasksInProjectUseCase(this.repository);
  @override
  Future<Result<Failure, List<Task>>> call(int params) => repository.getTasks(params);
}

class AddTaskUseCase implements UseCase<void, Task> {
  final TaskRepository repository;
  AddTaskUseCase(this.repository);
  @override
  Future<Result<Failure, void>> call(Task params) => repository.addTask(params);
}

class UpdateTaskUseCase implements UseCase<void, Task> {
  final TaskRepository repository;
  UpdateTaskUseCase(this.repository);
  @override
  Future<Result<Failure, void>> call(Task params) => repository.updateTask(params);
}

class DeleteTaskUseCase implements UseCase<void, int> {
  final TaskRepository repository;
  DeleteTaskUseCase(this.repository);

  @override
  Future<Result<Failure, void>> call(int params) => repository.deleteTask(params);
}

class DeleteProjectUseCase implements UseCase<void, int> {
  final TaskRepository repository;
  DeleteProjectUseCase(this.repository);

  @override
  Future<Result<Failure, void>> call(int params) => repository.deleteProject(params);
}