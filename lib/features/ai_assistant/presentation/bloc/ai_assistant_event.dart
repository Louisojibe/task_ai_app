part of 'ai_assistant_bloc.dart';
abstract class AiAssistantEvent extends Equatable {
  const AiAssistantEvent();
  @override
  List<Object> get props => [];
}

class GenerateTasks extends AiAssistantEvent {
  final String prompt;
  const GenerateTasks(this.prompt);
}
