import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/duration_constants.dart';
import 'app_exceptions.dart';
import 'error_messages.dart';

class ErrorHandler {
  void handleError(dynamic error) {
    if (error is AppExceptions) {
      _handleAppException(error);
    } else {
      _handleUnknownError(error);
    }
  }

  void _handleAppException(AppExceptions exception) {
    String message;

    switch (exception.runtimeType) {
      case NetworkException:
        message = ErrorMessages.noInternet;
        break;
      case ServerException:
        message = ErrorMessages.serverError;
        break;
      case TimeoutException:
        message = ErrorMessages.timeout;
        break;
      case AuthenticationException:
        message = ErrorMessages.unauthorized;
        break;
      default:
        message = exception.message;
    }

    Get.snackbar(
      ErrorMessages.error,
      message,
      duration: DurationConstants.snackbarDuration,
    );
  }

  void _handleUnknownError(dynamic error) {
    Get.snackbar(
      ErrorMessages.error,
      ErrorMessages.somethingWentWrong,
      duration: DurationConstants.snackbarDuration,
    );
  }
}
