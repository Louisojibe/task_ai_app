
import 'package:isar/isar.dart';

import '../../../../core/errors/failures/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../projects/domain/entities/project.dart';
import '../../../projects/domain/entities/project_with_stats.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_data_sources.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({required this.localDataSource, required this.remoteDataSource});

  @override
  Future<Result<Failure, List<ProjectWithStats>>> getProjectsWithStats() async {
    try {
      final isar = await localDataSource.isarService.db;

      // 1. Fetch all projects and all tasks in parallel
      final results = await Future.wait([
        isar.projects.where().findAll(),
        isar.tasks.where().findAll(),
      ]);

      final projects = results[0] as List<Project>;
      final tasks = results[1] as List<Task>;

      // 2. Group tasks by projectId for efficient lookup
      final tasksByProject = <int, List<Task>>{};
      for (final task in tasks) {
        (tasksByProject[task.projectId] ??= []).add(task);
      }

      // 3. Create the ProjectWithStats objects
      final projectsWithStats = projects.map((project) {
        final projectTasks = tasksByProject[project.id] ?? [];
        final completedCount = projectTasks.where((t) => t.isCompleted).length;

        return ProjectWithStats(
          project: project,
          totalTasks: projectTasks.length,
          completedTasks: completedCount,
        );
      }).toList();

      return Success(projectsWithStats);

    } catch (e) {
      return const FailureResult(CacheFailure('Failed to load projects with stats'));
    }
  }

  @override
  Future<Result<Failure, List<Project>>> getProjects() async {
    try {
      final projects = await localDataSource.getProjects();
      return Success(projects);
    } catch(e) {
      return const FailureResult(CacheFailure('Failed to load projects'));
    }
  }

  @override
  Future<Result<Failure, void>> addProject(Project project) async {
    try {
      await localDataSource.addProject(project);
      // In a real app you would sync this with a remote source as well
      return const Success(null);
    } catch(e) {
      return const FailureResult(CacheFailure('Failed to save project'));
    }
  }

  @override
  Future<Result<Failure, List<Task>>> getTasks(int projectId) async {
    try {
      final tasks = await localDataSource.getTasks(projectId);
      return Success(tasks);
    } catch(e) {
      return const FailureResult(CacheFailure('Failed to load tasks'));
    }
  }

  @override
  Future<Result<Failure, void>> addTask(Task task) async {
    try {
      // Optimistic update: save locally first for fast UI
      await localDataSource.addTask(task);
      // Then sync in background
      await remoteDataSource.syncTask(task);
      return const Success(null);
    } on Exception catch (e) {
      // This error means local save was ok, but remote sync failed.
      // We can handle this by showing a small "sync failed" icon on the task.
      // For simplicity, we just return a failure.
      return FailureResult(ServerFailure('Failed to sync task: ${e.toString()}'));
    }
  }

  @override
  Future<Result<Failure, void>> updateTask(Task task) async {
    try {
      await localDataSource.updateTask(task);
      await remoteDataSource.syncTask(task);
      return const Success(null);
    } on Exception catch (e) {
      return FailureResult(ServerFailure('Failed to sync task: ${e.toString()}'));
    }
  }

  @override
  Future<Result<Failure, void>> deleteTask(int taskId) async {
    try {
      await localDataSource.deleteTask(taskId);
      // In a real app, you would also call the remote data source to sync the deletion
      // await remoteDataSource.deleteTask(taskId);
      return const Success(null);
    } catch (e) {
      return const FailureResult(CacheFailure('Failed to delete task.'));
    }
  }

  @override
  Future<Result<Failure, void>> deleteProject(int projectId) async {
    try {
      await localDataSource.deleteProjectAndTasks(projectId);
      return const Success(null);
    } catch (e) {
      return const FailureResult(CacheFailure('Failed to delete project.'));
    }
  }
}