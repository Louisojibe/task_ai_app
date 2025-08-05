// lib/core/routing/app_router.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_ai_app/core/di/di.dart';
import 'package:task_ai_app/features/ai_assistant/presentation/pages/ai_assistant_page.dart';
import 'package:task_ai_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_ai_app/features/auth/presentation/pages/login_page.dart';
import 'package:task_ai_app/features/projects/presentation/bloc/project_bloc.dart';
import 'package:task_ai_app/features/projects/presentation/pages/dashboard_page.dart';
import 'package:task_ai_app/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:task_ai_app/features/tasks/presentation/pages/project_detail_page.dart';

// The new root widget that will host the BottomNavigationBar
class RootPage extends StatelessWidget {
  const RootPage({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Projects'),
          BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: 'AI Assistant'),
        ],
      ),
    );
  }
}

class AppRouter {
  final AuthBloc authBloc;
  AppRouter(this.authBloc);

  late final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) => const LoginPage(),
      ),
      // This is the new part for handling the bottom nav bar
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return RootPage(navigationShell: navigationShell);
        },
        branches: [
          // Branch 1: Projects Tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                  path: '/',
                  builder: (context, state) => const DashboardPage(),
                  routes: [
                    // Inside a GoRoute definition
                    GoRoute(
                      path: 'project/:pid',
                      pageBuilder: (context, state) { // Use pageBuilder instead of builder
                        final projectId = int.parse(state.pathParameters['pid']!);
                        return CustomTransitionPage(
                          key: state.pageKey,
                          child: BlocProvider.value(
                            value: sl<TaskBloc>(),
                            child: ProjectDetailPage(projectId: projectId),
                          ),
                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                            return FadeTransition(opacity: animation, child: child);
                          },
                        );
                      },
                    ),
                  ]
              ),
            ],
          ),
          // Branch 2: AI Assistant Tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ai-assistant',
                builder: (context, state) => const AiAssistantPage(),
              ),
            ],
          ),
        ],
      ),
    ],
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (BuildContext context, GoRouterState state) {
      final bool loggedIn = authBloc.state is AuthAuthenticated;
      final bool loggingIn = state.matchedLocation == '/login';

      if (!loggedIn && !loggingIn) {
        return '/login';
      }
      if (loggedIn && loggingIn) {
        return '/';
      }

      return null;
    },
  );
}

// A stream to make GoRouter listen to Bloc state changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    stream.asBroadcastStream().listen((_) => notifyListeners());
  }
}