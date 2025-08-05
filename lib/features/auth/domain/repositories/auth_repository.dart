import 'package:task_ai_app/core/usecase/usecase.dart';
import 'package:task_ai_app/features/auth/domain/entities/user.dart';

import '../../../../core/errors/failures/failures.dart';

abstract class AuthRepository {
  Future<Result<Failure, User>> login(String email, String password);
  Future<Result<Failure, User?>> checkAuthStatus();
  Future<Result<Failure, void>> logout();
}