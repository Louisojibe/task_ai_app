import 'package:task_ai_app/core/usecase/usecase.dart';
import 'package:task_ai_app/features/auth/domain/entities/user.dart';
import 'package:task_ai_app/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures/failures.dart';

class LoginUseCase implements UseCase<User, LoginParams> {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  @override
  Future<Result<Failure, User>> call(LoginParams params) async {
    return await repository.login(params.email, params.password);
  }
}

class LoginParams {
  final String email;
  final String password;
  LoginParams({required this.email, required this.password});
}