import 'failures.dart';

/// Lightweight success/failure wrapper returned by every repository
/// method, so the UI never deals with raw exceptions or nullable
/// "maybe it worked" values. Deliberately hand-rolled (no `dartz`,
/// no `freezed`) per the approved dependency policy.
sealed class Result<T> {
  const Result();

  /// Pattern-matches into [onSuccess] or [onFailure] and returns
  /// whatever they produce.
  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure failure) onFailure,
  }) {
    final self = this;
    if (self is Success<T>) return onSuccess(self.data);
    if (self is Error<T>) return onFailure(self.failure);
    throw StateError('Unhandled Result subtype: $runtimeType');
  }

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Error<T>;

  /// Returns the success value or `null` if this is a failure.
  T? get dataOrNull => this is Success<T> ? (this as Success<T>).data : null;

  /// Returns the failure or `null` if this is a success.
  Failure? get failureOrNull =>
      this is Error<T> ? (this as Error<T>).failure : null;
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Error<T> extends Result<T> {
  final Failure failure;
  const Error(this.failure);
}
