import 'dart:convert';

import '../../../core/errors/failures/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../tasks/domain/entities/task.dart';

// Mock Data Source
class AiRemoteDataSource {
  Future<String> generateTasksFromPrompt(String prompt) async {
    await Future.delayed(const Duration(seconds: 2));
    if (prompt.toLowerCase().contains("week")) {
      return """
      {
        "tasks": [
          { "title": "Draft quarterly report", "priority": "high" },
          { "title": "Team sync meeting", "priority": "medium" },
          { "title": "Review PRs", "priority": "medium" },
          { "title": "Go for a 30-minute walk", "priority": "low" },
          { "title": "Meditate for 10 minutes", "priority": "low" }
        ]
      }
      """;
    }
    throw Exception("Could not generate tasks for this prompt.");
  }
}

// Repository
class AiRepository {
  final AiRemoteDataSource remoteDataSource;
  AiRepository(this.remoteDataSource);

  Future<Result<Failure, List<Task>>> generateTasks(String prompt) async {
    try {
      final jsonString = await remoteDataSource.generateTasksFromPrompt(prompt);
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      final List<dynamic> taskListJson = decoded['tasks'];

      final tasks = taskListJson.map((json) {
        return Task(
          projectId: 0, // Placeholder
          title: json['title'],
          createdAt: DateTime.now(),
          priority: _parsePriority(json['priority']),
        );
      }).toList();

      return Success(tasks);
    } catch(e) {
      return const FailureResult(ServerFailure('Failed to generate tasks from AI.'));
    }
  }

  TaskPriority _parsePriority(String? priorityStr) {
    switch(priorityStr) {
      case 'high': return TaskPriority.high;
      case 'medium': return TaskPriority.medium;
      case 'low': return TaskPriority.low;
      default: return TaskPriority.medium;
    }
  }
}

// UseCase
class GenerateTasksUseCase implements UseCase<List<Task>, String> {
  final AiRepository repository;
  GenerateTasksUseCase(this.repository);
  @override
  Future<Result<Failure, List<Task>>> call(String params) => repository.generateTasks(params);
}