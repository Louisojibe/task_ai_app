import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_ai_app/core/di/di.dart' as di;

import 'core/routing/app_router.dart';
import 'core/utils/theme/app_theme.dart';
import 'features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/projects/presentation/bloc/project_bloc.dart';
import 'features/tasks/presentation/bloc/task_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // Initialize dependencies
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()..add(AppStarted())),
        BlocProvider(create: (_) => di.sl<ProjectBloc>()..add(LoadProjects())),
        BlocProvider(create: (_) => di.sl<TaskBloc>()),
        BlocProvider(create: (_) => di.sl<AiAssistantBloc>()),
      ],
      child: Builder(
          builder: (context) {
            final router = AppRouter(context.read<AuthBloc>()).router;
            return MaterialApp.router(
              title: 'Task AI',
              theme: AppTheme.lightTheme,
              routerConfig: router,
              debugShowCheckedModeBanner: false,
            );
          }
      ),
    );
  }
}