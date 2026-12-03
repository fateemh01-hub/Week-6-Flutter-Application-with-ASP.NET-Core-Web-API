import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../storage/token_storage_service.dart';
import 'login_interceptor.dart';
import 'auth_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient({required TokenStorageService storage}) {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(
          milliseconds: AppConstants.connectionTimeout,
        ),
        receiveTimeout: const Duration(
          milliseconds: AppConstants.receiveTimeout,
        ),
        sendTimeout: const Duration(
          milliseconds: AppConstants.connectionTimeout,
        ),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.addAll([
      LoginInterceptor(storage),
      AuthInterceptor(storage),
    ]);
  }
}