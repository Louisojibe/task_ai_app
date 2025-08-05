part of 'project_bloc.dart';

abstract class ProjectEvent extends Equatable {
  const ProjectEvent();
  @override
  List<Object> get props => [];
}
class LoadProjects extends ProjectEvent {}
class AddProject extends ProjectEvent {
  final String name;
  const AddProject(this.name);
}

class DeleteProject extends ProjectEvent {
  final int projectId;
  const DeleteProject(this.projectId);
}