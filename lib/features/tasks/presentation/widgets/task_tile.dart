import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constrants/colors.dart';
import '../../../../core/constrants/sizes.dart';
import '../../domain/entities/task.dart';
import '../bloc/task_bloc.dart';

// This is our "Simulated AI" for the bonus feature
String suggestNewTime(Task overdueTask) {
  final tomorrow = DateTime.now().add(const Duration(days: 1));
  if (tomorrow.weekday >= 1 && tomorrow.weekday <= 5) {
    return "How about Tomorrow at 10:00 AM?";
  }
  return "How about Monday at 9:00 AM?";
}

class TaskTile extends StatelessWidget {
  final Task task;
  const TaskTile({super.key, required this.task});

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return Colors.red.shade400;
      case TaskPriority.medium:
        return Colors.orange.shade500;
      case TaskPriority.low:
        return Colors.blue.shade400;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isOverdue = task.dueDate != null && task.dueDate!.isBefore(DateTime.now()) && !task.isCompleted;

    return Dismissible(
      key: Key('task_${task.id}'), // A unique key is required for Dismissible
      direction: DismissDirection.endToStart, // Swipe from right to left
      onDismissed: (direction) {
        // Dispatch the delete event when dismissed
        context.read<TaskBloc>().add(DeleteTask(task.id, task.projectId));
        ScaffoldMessenger.of(context)
          ..removeCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('"${task.title}" deleted')));
      },
      background: Container(
        color: kColorError,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: kSpacingM),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: Container( // The original root widget of the tile
        margin: const EdgeInsets.symmetric(vertical: kSpacingS),
        // ... rest of the Container decoration
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: kSpacingS, vertical: kSpacingXs),
          leading: Checkbox(
            value: task.isCompleted,
            onChanged: (bool? value) {
              if (value != null) {
                final updatedTask = task..isCompleted = value;
                context.read<TaskBloc>().add(UpdateTask(updatedTask));
              }
            },
            activeColor: kColorPrimary,
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: TextStyle(
                  decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  color: task.isCompleted ? kColorTextSecondary : kColorText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (task.dueDate != null) ...[
                const SizedBox(height: kSpacingXs),
                Text(
                  'Due: ${DateFormat.yMd().format(task.dueDate!)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isOverdue ? kColorError : kColorTextSecondary,
                      fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal
                  ),
                ),
              ]
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: kSpacingS, vertical: kSpacingXs),
                decoration: BoxDecoration(
                  color: _getPriorityColor(task.priority).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(kRadiusM),
                ),
                child: Text(
                  task.priority.name.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: _getPriorityColor(task.priority),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (isOverdue)
                IconButton(
                  icon: const Icon(Icons.lightbulb_outline, color: kColorAccent),
                  onPressed: () => _showSuggestionDialog(context),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuggestionDialog(BuildContext context) {
    final suggestion = suggestNewTime(task);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reschedule Task?'),
        content: Text(suggestion),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              // Simple parsing for demo purposes
              final now = DateTime.now();
              final tomorrow = DateTime(now.year, now.month, now.day + 1, 10);
              final updatedTask = task..dueDate = tomorrow;
              context.read<TaskBloc>().add(UpdateTask(updatedTask));
              Navigator.pop(ctx);
            },
            child: const Text('Accept'),
          ),
        ],
      ),
    );
  }
}