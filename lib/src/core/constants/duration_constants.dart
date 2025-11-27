library duration_constants;

class DurationConstants {
  // API Timeouts
  static const Duration apiConnectTimeout = Duration(seconds: 30);
  static const Duration apiReceiveTimeout = Duration(seconds: 30);
  static const Duration apiSendTimeout = Duration(seconds: 30);
  static const Duration apiTimeout = Duration(seconds: 30);

  // Animations
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration toastDuration = Duration(seconds: 3);
  static const Duration snackbarDuration = Duration(seconds: 4);
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration buttonAnimation = Duration(milliseconds: 200);
  static const Duration rippleAnimation = Duration(milliseconds: 400);
  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  // Debounce & Throttle
  static const Duration debounce = Duration(milliseconds: 500);
  static const Duration throttle = Duration(milliseconds: 300);
  static const Duration fastDebounce = Duration(milliseconds: 200);
  static const Duration slowDebounce = Duration(milliseconds: 1000);

  // Cache Durations
  static const Duration cacheShort = Duration(minutes: 10);
  static const Duration cacheMedium = Duration(hours: 1);
  static const Duration cacheLong = Duration(days: 1);
  static const Duration cacheVeryLong = Duration(days: 7);

  // Refresh Intervals
  static const Duration refreshHome = Duration(minutes: 5);
  static const Duration refreshNotifications = Duration(minutes: 15);
  static const Duration refreshProfile = Duration(hours: 1);

  // Delays
  static const Duration fakeApiDelay = Duration(seconds: 1);
  static const Duration splashToHomeDelay = Duration(milliseconds: 500);
  static const Duration beforeRequestDelay = Duration(milliseconds: 300);

  // Retry Intervals
  static const Duration retryInitialDelay = Duration(seconds: 1);
  static const Duration retryMaxDelay = Duration(seconds: 10);
  static const int maxRetryAttempts = 3;

  // Session Timeouts
  static const Duration sessionTimeout = Duration(minutes: 15);
  static const Duration tokenRefreshInterval = Duration(minutes: 10);

  // UI Durations
  static const Duration tooltipDelay = Duration(milliseconds: 500);
  static const Duration longPressDelay = Duration(milliseconds: 500);
  static const Duration splashMinDisplayTime = Duration(seconds: 2);

  // Audio/Video Durations
  static const Duration audioNotification = Duration(milliseconds: 500);
  static const Duration videoIntro = Duration(seconds: 10);

  // Get formatted duration for API
  static String getFormattedApiTimeout() {
    return '${apiTimeout.inSeconds} seconds';
  }
}

// class DurationConstants {
//   // Animation Durations
//   static const Duration animationShort = Duration(milliseconds: 200);
//   static const Duration animationMedium = Duration(milliseconds: 300);
//   static const Duration animationLong = Duration(milliseconds: 500);

//   // Debounce & Throttle
//   static const Duration debounceTime = Duration(milliseconds: 500);
//   static const Duration throttleTime = Duration(milliseconds: 300);

//   // Snackbar & Toast
//   static const Duration snackbarShort = Duration(seconds: 2);
//   static const Duration snackbarMedium = Duration(seconds: 3);
//   static const Duration snackbarLong = Duration(seconds: 5);

//   // API Timeouts
//   static const Duration connectionTimeout = Duration(seconds: 30);
//   static const Duration receiveTimeout = Duration(seconds: 30);
//   static const Duration sendTimeout = Duration(seconds: 30);

//   // Retry Delays
//   static const Duration retryDelay = Duration(seconds: 2);
// }
