library app_strings;

class AppStrings {
  // App Info
  static const String appName = 'MyApp';
  static const String appVersion = 'Version 1.0.0';
  // Localization
  static const String defaultLocale = 'en';
  static const List<String> supportedLocales = ['en', 'ar'];
  // Common
  static const String ok = 'OK';
  static const String cancel = 'Cancel';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String retry = 'Retry';
  static const String close = 'Close';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String confirm = 'Confirm';
  static const String back = 'Back';
  static const String next = 'Next';
  static const String skip = 'Skip';
  static const String done = 'Done';

  // Auth
  static const String login = 'Login';
  static const String register = 'Register';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String rememberMe = 'Remember me';
  static const String createAccount = 'Create Account';
  static const String alreadyHaveAccount = 'Already have an account?';

  // Validation
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String invalidPassword =
      'Password must be at least 6 characters';
  static const String passwordMismatch = 'Passwords do not match';

  // Errors
  static const String error = 'Error';
  static const String somethingWentWrong = 'Something went wrong';
  static const String noInternet = 'No Internet Connection';
  static const String serverError = 'Server Error';
  static const String timeoutError = 'Request Timeout';
  static const String unauthorized = 'Unauthorized Access';

  // Success
  static const String success = 'Success';
  static const String operationCompleted = 'Operation completed successfully';

  // Messages
  static const String loading = 'Loading...';
  static const String processing = 'Processing...';
  static const String noData = 'No data available';
  static const String tryAgain = 'Please try again';
  static const String connectionRestored = 'Connection restored';
}

class AppKeys {
  static const String appInitialized = 'app_initialized';
  static const int fabricsId = 13;
}
