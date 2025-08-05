import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../projects/domain/entities/project.dart';
import '../../../projects/domain/entities/project_with_stats.dart';
import '../../../tasks/domain/entities/task.dart';
import '../../../projects/presentation/bloc/project_bloc.dart';
import '../../../tasks/presentation/bloc/task_bloc.dart';
import '../bloc/ai_assistant_bloc.dart';

class AiAssistantPage extends StatefulWidget {
  const AiAssistantPage({super.key});

  @override
  State<AiAssistantPage> createState() => _AiAssistantPageState();
}

class _AiAssistantPageState extends State<AiAssistantPage> {
  final _promptController = TextEditingController();
  ProjectWithStats? _selectedProject;
  final Set<Task> _tasksToImport = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Assistant'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _promptController,
              decoration: InputDecoration(
                labelText: 'Enter a prompt...',
                hintText: 'e.g., "Plan my week with work and wellness tasks"',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (_promptController.text.isNotEmpty) {
                      context.read<AiAssistantBloc>().add(GenerateTasks(_promptController.text));
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocConsumer<AiAssistantBloc, AiAssistantState>(
                listener: (context, state) {
                  if (state is AiAssistantSuccess) {
                    _tasksToImport.clear();
                    _tasksToImport.addAll(state.tasks); // Select all by default
                  }
                },
                builder: (context, state) {
                  if (state is AiAssistantLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is AiAssistantSuccess) {
                    return ListView.builder(
                      itemCount: state.tasks.length,
                      itemBuilder: (context, index) {
                        final task = state.tasks[index];
                        return CheckboxListTile(
                          title: Text(task.title),
                          subtitle: Text('Priority: ${task.priority.name}'),
                          value: _tasksToImport.contains(task),
                          onChanged: (bool? value) {
                            setState(() {
                              if (value == true) {
                                _tasksToImport.add(task);
                              } else {
                                _tasksToImport.remove(task);
                              }
                            });
                          },
                        );
                      },
                    );
                  }
                  if (state is AiAssistantFailure) {
                    return Center(child: Text(state.message));
                  }
                  return const Center(child: Text('Generate tasks to see them here.'));
                },
              ),
            ),
            if (context.watch<AiAssistantBloc>().state is AiAssistantSuccess) _buildImportSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildImportSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Row(
        children: [
          Expanded(
            child: BlocBuilder<ProjectBloc, ProjectState>(
              builder: (context, state) {
                if (state is ProjectLoaded) {
                  return DropdownButtonFormField<ProjectWithStats>(
                    value: _selectedProject,
                    hint: const Text('Select Project'),
                    // The 'p' is now a ProjectWithStats object, so we access the name via p.project.name
                    items: state.projects.map((p) => DropdownMenuItem(value: p, child: Text(p.project.name))).toList(),
                    onChanged: (ProjectWithStats? value) { // The type of 'value' also changes here
                      setState(() {
                        _selectedProject = value;
                      });
                    },
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: (_selectedProject != null && _tasksToImport.isNotEmpty) ? _importTasks : null,
            child: const Text('Import'),
          ),
        ],
      ),
    );
  }

  void _importTasks() {
    final taskBloc = context.read<TaskBloc>();
    for (final task in _tasksToImport) {
      // Access the id from the nested project object
      final taskWithProjectId = task..projectId = _selectedProject!.project.id;
      taskBloc.add(AddTask(taskWithProjectId));
    }
    ScaffoldMessenger.of(context).showSnackBar(
      // Access the name from the nested project object
      SnackBar(content: Text('${_tasksToImport.length} tasks imported to ${_selectedProject!.project.name}')),
    );
    _promptController.clear();
    // We can simplify this by re-emitting the initial state
    context.read<AiAssistantBloc>().emit(AiAssistantInitial());
  }
}