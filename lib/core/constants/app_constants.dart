class AppConstants {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://192.168.0.156:5000',
  );

  static const String registerEndpoint = '/api/Auth/register';
  static const String loginEndpoint = '/api/Auth/login';

  static const String productsEndpoint = '/api/Products';

  static const String accessTokenKey = 'accessToken';
  static const String refreshTokenKey = 'refreshToken';
  static const String userEmailKey = 'userEmail';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
}