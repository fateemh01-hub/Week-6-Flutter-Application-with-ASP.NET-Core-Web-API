import 'package:dio/dio.dart';

import '../storage/token_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorageService storage;

  AuthInterceptor(this.storage);

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await storage.clearStorage();
    }

    handler.next(err);
  }
}