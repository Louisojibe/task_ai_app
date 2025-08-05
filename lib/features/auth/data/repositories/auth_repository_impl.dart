import 'package:task_ai_app/core/usecase/usecase.dart';
import 'package:task_ai_app/features/auth/data/datasources/auth_data_sources.dart';
import 'package:task_ai_app/features/auth/domain/entities/user.dart';
import 'package:task_ai_app/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures/failures.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<Failure, User>> login(String email, String password) async {
    try {
      final token = await remoteDataSource.login(email, password);
      await localDataSource.saveToken(token);
      // In a real app, you'd decode the token to get user info
      final user = User(id: '123', email: email);
      return Success(user);
    } catch (e) {
      return const FailureResult(ServerFailure('Invalid email or password.'));
    }
  }

  @override
  Future<Result<Failure, User?>> checkAuthStatus() async {
    try {
      final token = await localDataSource.getToken();
      if (token != null) {
        // Here you would validate the token, for now we assume it's valid
        final user = User(id: '123', email: 'test@example.com');
        return Success(user);
      } else {
        return const Success(null);
      }
    } catch (e) {
      return const FailureResult(CacheFailure('Could not retrieve session.'));
    }
  }

  @override
  Future<Result<Failure, void>> logout() async {
    try {
      await localDataSource.clearToken();
      return const Success(null);
    } catch (e) {
      return const FailureResult(CacheFailure('Could not logout.'));
    }
  }
}