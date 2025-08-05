

// A simple Either type
import '../errors/failures/failures.dart';

abstract class Result<F, S> {
  const Result();
  bool get isSuccess;
  bool get isFailure;
}

class Success<F, S> extends Result<F, S> {
  final S value;
  const Success(this.value);
  @override
  bool get isSuccess => true;
  @override
  bool get isFailure => false;
}

class FailureResult<F, S> extends Result<F, S> {
  final F failure;
  const FailureResult(this.failure);
  @override
  bool get isSuccess => false;
  @override
  bool get isFailure => true;

  // Helper to use fold-like syntax
  T fold<T>(T Function(F failure) fn, T Function(S value) _) => fn(failure);
}

// Extension to make it easier to work with the custom Result type
extension ResultX<F, S> on Result<F, S> {
  T fold<T>(T Function(F failure) onFailure, T Function(S success) onSuccess) {
    if (this is Success<F, S>) {
      return onSuccess((this as Success<F, S>).value);
    } else {
      return onFailure((this as FailureResult<F, S>).failure);
    }
  }
}

// Usecase base class
abstract class UseCase<Type, Params> {
  Future<Result<Failure, Type>> call(Params params);
}

// No-parameter usecase
abstract class UseCaseWithoutParams<Type> {
  Future<Result<Failure, Type>> call();
}

class NoParams {}