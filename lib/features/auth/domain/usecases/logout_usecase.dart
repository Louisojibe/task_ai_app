import 'package:task_ai_app/core/usecase/usecase.dart';
import 'package:task_ai_app/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures/failures.dart';

class LogoutUseCase implements UseCaseWithoutParams<void> {
  final AuthRepository repository;
  LogoutUseCase(this.repository);

  @override
  Future<Result<Failure, void>> call() async {
    return await repository.logout();
  }
}