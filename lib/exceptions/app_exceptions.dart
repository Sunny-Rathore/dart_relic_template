class AppException implements Exception {
  final String message;
  final int statusCode;

  const AppException(this.message, this.statusCode);
}

class NoFoundException extends AppException {
  NoFoundException(String message) : super(message, 404);
}

class UnauthorizedException extends AppException {
  UnauthorizedException(String message) : super(message, 401);
}

class BadRequestException extends AppException {
  BadRequestException(String message) : super(message, 400);
}

/// Thrown when a resource already exists (e.g. duplicate email). HTTP 409.
class ConflictException extends AppException {
  ConflictException(String message) : super(message, 409);
}

/// Thrown when input fails manual validation. HTTP 422.
class ValidationException extends AppException {
  ValidationException(String message) : super(message, 422);
}
