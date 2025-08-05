import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_ai_app/core/usecase/usecase.dart';

import '../../../tasks/domain/entities/task.dart';
import '../../data/ai_data_sources_and_repo.dart';

part 'ai_assistant_event.dart';
part 'ai_assistant_state.dart';

class AiAssistantBloc extends Bloc<AiAssistantEvent, AiAssistantState> {
  final GenerateTasksUseCase generateTasksUseCase;
  AiAssistantBloc({required this.generateTasksUseCase}) : super(AiAssistantInitial()) {
    on<GenerateTasks>(_onGenerateTasks);
  }

  Future<void> _onGenerateTasks(GenerateTasks event, Emitter<AiAssistantState> emit) async {
    emit(AiAssistantLoading());
    final result = await generateTasksUseCase(event.prompt);
    result.fold(
          (failure) => emit(AiAssistantFailure(failure.message)),
          (tasks) => emit(AiAssistantSuccess(tasks)),
    );
  }
}