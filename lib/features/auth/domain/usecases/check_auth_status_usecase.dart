import 'package:task_ai_app/core/usecase/usecase.dart';
import 'package:task_ai_app/features/auth/domain/entities/user.dart';
import 'package:task_ai_app/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures/failures.dart';

class CheckAuthStatusUseCase implements UseCaseWithoutParams<User?> {
  final AuthRepository repository;
  CheckAuthStatusUseCase(this.repository);

  @override
  Future<Result<Failure, User?>> call() async {
    return await repository.checkAuthStatus();
  }
}
