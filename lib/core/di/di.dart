import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_ai_app/core/services/isar_service.dart';
import 'package:task_ai_app/features/ai_assistant/data/ai_data_sources_and_repo.dart';
import 'package:task_ai_app/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart';
import 'package:task_ai_app/features/auth/data/datasources/auth_data_sources.dart';
import 'package:task_ai_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:task_ai_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:task_ai_app/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:task_ai_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:task_ai_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:task_ai_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_ai_app/features/projects/presentation/bloc/project_bloc.dart';
import 'package:task_ai_app/features/tasks/data/datasources/task_data_sources.dart';
import 'package:task_ai_app/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_ai_app/features/tasks/domain/repositories/task_repository.dart';
import 'package:task_ai_app/features/tasks/domain/usecases/task_usecases.dart';
import 'package:task_ai_app/features/tasks/presentation/bloc/task_bloc.dart';

final sl = GetIt.instance; // sl is short for Service Locator

Future<void> init() async {
  // Blocs
  sl.registerFactory(() => AuthBloc(loginUseCase: sl(), logoutUseCase: sl(), checkAuthStatusUseCase: sl()));
  sl.registerFactory(() => ProjectBloc(getProjectsUseCase: sl(), addProjectUseCase: sl(), deleteProjectUseCase: sl()));
  sl.registerFactory(() => TaskBloc(getTasksInProjectUseCase: sl(), addTaskUseCase: sl(), updateTaskUseCase: sl(), deleteTaskUseCase: sl()));
  sl.registerFactory(() => AiAssistantBloc(generateTasksUseCase: sl()));

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => CheckAuthStatusUseCase(sl()));
  sl.registerLazySingleton(() => GetProjectsUseCase(sl()));
  sl.registerLazySingleton(() => AddProjectUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksInProjectUseCase(sl()));
  sl.registerLazySingleton(() => AddTaskUseCase(sl()));
  sl.registerLazySingleton(() => UpdateTaskUseCase(sl()));
  sl.registerLazySingleton(() => GenerateTasksUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTaskUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProjectUseCase(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));
  sl.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(localDataSource: sl(), remoteDataSource: sl()));
  sl.registerLazySingleton<AiRepository>(() => AiRepository(sl()));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl());
  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(sharedPreferences: sl()));
  sl.registerLazySingleton<TaskLocalDataSource>(() => TaskLocalDataSource(sl()));
  sl.registerLazySingleton<TaskRemoteDataSource>(() => TaskRemoteDataSource());
  sl.registerLazySingleton<AiRemoteDataSource>(() => AiRemoteDataSource());

  // External / Core
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => IsarService());
}