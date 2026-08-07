/// Base failure type. Repositories never throw raw exceptions up to
/// Domain/Presentation — they return a [Result] wrapping a [Failure]
/// instead (see `core/error/result.dart`).
///
/// Implemented as a plain sealed-style class hierarchy (no `freezed`)
/// per the approved dependency policy.
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => '$runtimeType: $message${code != null ? ' ($code)' : ''}';
}

/// Local Isar database read/write failure.
class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, {super.code});
}

/// Firebase / connectivity failure.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// Input validation failure (form fields, business rule violations).
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Authentication / authorization failure.
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});
}

/// Permission / role-based access control failure.
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code});
}

/// Data synchronization / conflict failure.
class SyncFailure extends Failure {
  const SyncFailure(super.message, {super.code});
}

/// Catch-all for unexpected errors — should be rare; every known
/// failure mode should map to one of the specific types above.
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}
