import 'package:isar/isar.dart';

part 'task.g.dart';

enum TaskPriority { low, medium, high }

@collection
class Task {
  Id id = Isar.autoIncrement;
  late int projectId;
  late String title;
  String? description;
  late bool isCompleted;

  @Enumerated(EnumType.name)
  late TaskPriority priority;

  DateTime? dueDate;
  late DateTime createdAt;

  Task({
    required this.projectId,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.priority = TaskPriority.medium,
    this.dueDate,
    required this.createdAt,
  });
}