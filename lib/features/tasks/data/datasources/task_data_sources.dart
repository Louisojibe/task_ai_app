import 'dart:math';
import 'package:isar/isar.dart';
import 'package:task_ai_app/core/services/isar_service.dart';

import '../../../projects/domain/entities/project.dart';
import '../../domain/entities/task.dart';

// LOCAL DATA SOURCE
class TaskLocalDataSource {
  final IsarService isarService;
  TaskLocalDataSource(this.isarService);

  Future<List<Project>> getProjects() async {
    final isar = await isarService.db;
    return await isar.projects.where().findAll();
  }

  Future<void> addProject(Project project) async {
    final isar = await isarService.db;
    await isar.writeTxn(() async => await isar.projects.put(project));
  }

  Future<List<Task>> getTasks(int projectId) async {
    final isar = await isarService.db;
    return await isar.tasks.filter().projectIdEqualTo(projectId).findAll();
  }

  Future<void> addTask(Task task) async {
    final isar = await isarService.db;
    await isar.writeTxn(() async => await isar.tasks.put(task));
  }

  Future<void> updateTask(Task task) async {
    final isar = await isarService.db;
    await isar.writeTxn(() async => await isar.tasks.put(task));
  }

  Future<bool> deleteTask(int taskId) async {
    final isar = await isarService.db;
    return await isar.writeTxn(() async => await isar.tasks.delete(taskId));
  }

  Future<void> deleteProjectAndTasks(int projectId) async {
    final isar = await isarService.db;
    await isar.writeTxn(() async {
      // 1. Delete all tasks associated with the project
      await isar.tasks.filter().projectIdEqualTo(projectId).deleteAll();
      // 2. Delete the project itself
      await isar.projects.delete(projectId);
    });
  }
}

// REMOTE DATA SOURCE (MOCK)
class TaskRemoteDataSource {
  Future<void> syncTask(Task task) async {
    await Future.delayed(const Duration(seconds: 1));
    print('TASK SYNCED WITH SERVER: ${task.title}');
    // In a real app, you'd make an HTTP request here.
    if (Random().nextDouble() < 0.1) { // 10% chance of failure
      throw Exception("Sync failed");
    }
  }
}