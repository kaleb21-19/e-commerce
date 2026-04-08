// lib/core/failures.dart
sealed class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = "No internet connection. Please check your network.",
  ]);
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(String message, {this.statusCode}) : super(message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([
    super.message = "Session expired. Please log in again.",
  ]);
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>?
  fieldErrors; // optional — for per-field display
  const ValidationFailure(String message, {this.fieldErrors}) : super(message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = "An unexpected error occurred."]);
}
