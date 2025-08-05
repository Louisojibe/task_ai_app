import 'package:equatable/equatable.dart';
import 'package:task_ai_app/features/projects/domain/entities/project.dart';

class ProjectWithStats extends Equatable {
  final Project project;
  final int totalTasks;
  final int completedTasks;

  const ProjectWithStats({
    required this.project,
    required this.totalTasks,
    required this.completedTasks,
  });

  @override
  List<Object?> get props => [project, totalTasks, completedTasks];
}