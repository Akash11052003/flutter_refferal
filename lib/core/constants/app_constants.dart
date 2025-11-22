class AppConstants {
  // API Base URLs
  static const String baseUrl = 'https://api.fitkhao.com'; // Replace with your API URL
  static const String apiVersion = '/v1';

  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  static const String refreshTokenEndpoint = '/auth/refresh';

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';

  // Timeout
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // App Info
  static const String appName = 'Fitkhao Kitchen';
  static const String appVersion = '1.0.0';
}
