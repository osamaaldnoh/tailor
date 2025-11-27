class AppExceptions implements Exception {
  final String message;
  final String? code;
  final StackTrace? stackTrace;

  AppExceptions({required this.message, this.code, this.stackTrace});

  @override
  String toString() => '[$code] $message';
}

// Specific exceptions
class NetworkException extends AppExceptions {
  NetworkException(String message)
    : super(message: message, code: 'NETWORK_ERROR');
}

class ServerException extends AppExceptions {
  ServerException(String message)
    : super(message: message, code: 'SERVER_ERROR');
}

class CacheException extends AppExceptions {
  CacheException(String message) : super(message: message, code: 'CACHE_ERROR');
}

class ValidationException extends AppExceptions {
  ValidationException(String message)
    : super(message: message, code: 'VALIDATION_ERROR');
}

class AuthenticationException extends AppExceptions {
  AuthenticationException(String message)
    : super(message: message, code: 'AUTH_ERROR');
}

class PermissionException extends AppExceptions {
  PermissionException(String message)
    : super(message: message, code: 'PERMISSION_ERROR');
}

class TimeoutException extends AppExceptions {
  TimeoutException(String message)
    : super(message: message, code: 'TIMEOUT_ERROR');
}

class LocalDBException extends AppExceptions {
  LocalDBException(String? message)
    : super(message: message ?? 'Local DataBase Exception');
}

// class AppExceptions implements Exception {
//   final String message;
//   final int? code;

//   AppExceptions(this.message, {this.code});

//   @override
//   String toString() => message;
// }

// class CacheException extends AppExceptions {
//   CacheException(String message) : super(message);
// }

// class ServerException extends AppExceptions {
//   ServerException(String message, {int? code}) : super(message, code: code);
// }

// class NetworkException extends AppExceptions {
//   NetworkException(String message) : super(message);
// }

// class UnauthorizedException extends AppExceptions {
//   UnauthorizedException(String message) : super(message);
// }

// class ValidationException extends AppExceptions {
//   ValidationException(String message) : super(message);
// }

// class NotFoundException extends AppExceptions {
//   NotFoundException(String message) : super(message);
// }

// class TimeoutException extends AppExceptions {
//   TimeoutException(String message) : super(message);
// }

// class BadRequestException extends AppExceptions {
//   BadRequestException(String message) : super(message);
// }

// class ForbiddenException extends AppExceptions {
//   ForbiddenException(String message) : super(message);
// }

// class ConflictException extends AppExceptions {
//   ConflictException(String message) : super(message);
// }

// class InternalServerErrorException extends AppExceptions {
//   InternalServerErrorException(String message) : super(message);
// }

// class ServiceUnavailableException extends AppExceptions {
//   ServiceUnavailableException(String message) : super(message);
// }

// class UnknownException extends AppExceptions {
//   UnknownException(String message) : super(message);
// }
