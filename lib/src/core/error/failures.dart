class Failure {
  final String message;
  final int? code;
  final dynamic data;

  Failure({required this.message, this.code, this.data});

  @override
  String toString() => 'Failure: $message (Code: $code)';
}

class NetworkFailure extends Failure {
  NetworkFailure(String message) : super(message: message, code: 1000);
}

class ServerFailure extends Failure {
  ServerFailure(String message, {int? statusCode})
    : super(message: message, code: statusCode);
}

class CacheFailure extends Failure {
  CacheFailure(String message) : super(message: message, code: 2000);
}

class ValidationFailure extends Failure {
  ValidationFailure(String message) : super(message: message, code: 3000);
}

class DatabaseFailure extends Failure {
  DatabaseFailure(String message) : super(message: message, code: 4000);
}

// import 'package:equatable/equatable.dart';

// abstract class Failure extends Equatable {
//   final String message;
//   final int? code;

//   const Failure(this.message, {this.code});

//   @override
//   List<Object?> get props => [message, code];
// }

// class ServerFailure extends Failure {
//   const ServerFailure(String message, {int? code}) : super(message, code: code);
// }

// class CacheFailure extends Failure {
//   const CacheFailure(String message) : super(message);
// }

// class NetworkFailure extends Failure {
//   const NetworkFailure(String message) : super(message);
// }

// class ValidationFailure extends Failure {
//   const ValidationFailure(String message) : super(message);
// }

// class UnauthorizedFailure extends Failure {
//   const UnauthorizedFailure(String message) : super(message);
// }

// class NotFoundFailure extends Failure {
//   const NotFoundFailure(String message) : super(message);
// }

// class TimeoutFailure extends Failure {
//   const TimeoutFailure(String message) : super(message);
// }

// class BadRequestFailure extends Failure {
//   const BadRequestFailure(String message) : super(message);
// }

// class ConflictFailure extends Failure {
//   const ConflictFailure(String message) : super(message);
// }
