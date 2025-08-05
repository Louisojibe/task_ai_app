part of 'ai_assistant_bloc.dart';
abstract class AiAssistantState extends Equatable {
  const AiAssistantState();
  @override
  List<Object> get props => [];
}
class AiAssistantInitial extends AiAssistantState {}
class AiAssistantLoading extends AiAssistantState {}
class AiAssistantSuccess extends AiAssistantState {
  final List<Task> tasks;
  const AiAssistantSuccess(this.tasks);
}
class AiAssistantFailure extends AiAssistantState {
  final String message;
  const AiAssistantFailure(this.message);
}