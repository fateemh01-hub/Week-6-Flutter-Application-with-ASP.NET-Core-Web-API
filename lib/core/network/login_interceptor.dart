import 'package:dio/dio.dart';

import '../storage/token_storage_service.dart';

class LoginInterceptor extends Interceptor {
  final TokenStorageService storage;

  LoginInterceptor(this.storage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final token = storage.getAccessToken();

    final isAuthRequest =
        options.path.toLowerCase().contains('/api/auth/login') ||
        options.path.toLowerCase().contains('/api/auth/register');

    if (!isAuthRequest && token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}