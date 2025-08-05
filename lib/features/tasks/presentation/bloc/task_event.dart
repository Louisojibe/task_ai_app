part of 'task_bloc.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();
  @override
  List<Object> get props => [];
}
class LoadTasks extends TaskEvent {
  final int projectId;
  const LoadTasks(this.projectId);
}
class AddTask extends TaskEvent {
  final Task task;
  const AddTask(this.task);
}
class UpdateTask extends TaskEvent {
  final Task task;
  const UpdateTask(this.task);
}

class DeleteTask extends TaskEvent {
  final int taskId;
  final int projectId;
  const DeleteTask(this.taskId, this.projectId);
}