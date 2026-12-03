import 'package:dio/dio.dart';

import '../core/constants/app_constants.dart';
import '../core/errors/api_error_handler.dart';
import '../core/storage/token_storage_service.dart';
import '../data/models/auth_response.dart';
import '../data/models/login_request.dart';
import '../data/models/register_request.dart';

class AuthRepository {
  final Dio dio;
  final TokenStorageService storage;

  AuthRepository({
    required this.dio,
    required this.storage,
  });

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await dio.post(
        AppConstants.loginEndpoint,
        data: request.toJson(),
      );

      final authResponse = AuthResponse.fromJson(
        Map<String, dynamic>.from(response.data),
      );

      await storage.saveAccessToken(authResponse.token);
      await storage.saveUserEmail(authResponse.user.email);

      return authResponse;
    } on DioException catch (error) {
      throw Exception(ApiErrorHandler.handle(error));
    }
  }

  Future<void> register(RegisterRequest request) async {
    try {
      await dio.post(
        AppConstants.registerEndpoint,
        data: request.toJson(),
      );
    } on DioException catch (error) {
      throw Exception(ApiErrorHandler.handle(error));
    }
  }

  Future<void> logout() async {
    await storage.clearStorage();
  }
}