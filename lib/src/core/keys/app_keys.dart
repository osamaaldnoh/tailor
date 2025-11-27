import 'package:flutter/foundation.dart';

class AppKeys {
  // Shared Preferences Keys
  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String userData = 'user_data';
  static const String appTheme = 'app_theme';
  static const String appLanguage = 'app_language';
  static const String firstLaunch = 'first_launch';

  // Secure Storage Keys
  static const String biometricToken = 'biometric_token';
  static const String encryptionKey = 'encryption_key';

  // API Keys
  static const String apiKey = 'api_key';

  // Widget Keys
  static const Key loginButtonKey = Key('login_button');
  static const Key emailFieldKey = Key('email_field');
  static const Key passwordFieldKey = Key('password_field');
}
