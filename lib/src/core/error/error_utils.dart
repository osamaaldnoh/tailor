// import 'package:dio/dio.dart';

// import 'app_exceptions.dart';
// import 'error_messages.dart';

// class ErrorUtils {
//   static AppExceptions parseError(dynamic error) {
//     if (error is AppExceptions) {
//       return error;
//     } else if (error is DioException) {
//       return AppExceptions(
//         message: error.message ?? ErrorMessages.unknownError,
//         code: 'DIO_ERROR',
//       );
//     } else {
//       return AppExceptions(
//         message: ErrorMessages.unknownError,
//         code: 'UNKNOWN_ERROR',
//       );
//     }
//   }
// }
