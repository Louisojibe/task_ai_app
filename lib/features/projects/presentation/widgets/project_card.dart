import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_ai_app/features/projects/domain/entities/project_with_stats.dart';

import '../../../../core/constrants/colors.dart';
import '../../../../core/constrants/sizes.dart';
import '../bloc/project_bloc.dart';

class ProjectCard extends StatelessWidget {
  // Change the input parameter
  final ProjectWithStats projectWithStats;
  const ProjectCard({super.key, required this.projectWithStats});

  @override
  Widget build(BuildContext context) {
    // GET DATA FROM THE STATE OBJECT - NO MORE HARDCODED VALUES!
    final project = projectWithStats.project;
    final totalTasks = projectWithStats.totalTasks;
    final completedTasks = projectWithStats.completedTasks;
    final double progress = totalTasks > 0 ? completedTasks / totalTasks : 0;

    return Dismissible(
      key: Key('project_${project.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        context.read<ProjectBloc>().add(DeleteProject(project.id));
        ScaffoldMessenger.of(context)
          ..removeCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('"${project.name}" deleted')));
      },
      background: Container(
        decoration: BoxDecoration(
          color: kColorError,
          borderRadius: BorderRadius.circular(kRadiusL),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: kSpacingL),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child:  InkWell(
        onTap: () => context.go('/project/${project.id}'),
        borderRadius: BorderRadius.circular(kRadiusL),
        child: Container(
          padding: const EdgeInsets.all(kSpacingM),
          decoration: BoxDecoration(
            color: kColorSurface,
            borderRadius: BorderRadius.circular(kRadiusL),
            border: Border.all(color: kColorBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: kColorText,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Text(
                // Use the dynamic data
                '$completedTasks / $totalTasks tasks',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: kColorTextSecondary,
                ),
              ),
              const SizedBox(height: kSpacingS),
              LinearProgressIndicator(
                // Use the dynamic progress
                value: progress,
                backgroundColor: kColorBorder,
                valueColor: const AlwaysStoppedAnimation<Color>(kColorPrimary),
                borderRadius: BorderRadius.circular(kRadiusS),
              ),
            ],
          ),
        ),
      ),
    );
  }
}