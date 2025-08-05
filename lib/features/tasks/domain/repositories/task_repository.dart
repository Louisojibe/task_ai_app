

import '../../../../core/errors/failures/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../projects/domain/entities/project.dart';
import '../../../projects/domain/entities/project_with_stats.dart';
import '../entities/task.dart';

abstract class TaskRepository {
  Future<Result<Failure, List<ProjectWithStats>>> getProjectsWithStats();

  Future<Result<Failure, List<Project>>> getProjects();
  Future<Result<Failure, void>> addProject(Project project);
  Future<Result<Failure, List<Task>>> getTasks(int projectId);
  Future<Result<Failure, void>> addTask(Task task);
  Future<Result<Failure, void>> updateTask(Task task);
  Future<Result<Failure, void>> deleteTask(int taskId);
  Future<Result<Failure, void>> deleteProject(int projectId);
}