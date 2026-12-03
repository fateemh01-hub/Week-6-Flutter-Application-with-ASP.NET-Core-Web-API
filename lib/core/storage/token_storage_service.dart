import 'package:get_storage/get_storage.dart';

import '../constants/app_constants.dart';

class TokenStorageService {
  final GetStorage _storage = GetStorage();

  // Save access token
  Future<void> saveAccessToken(String token) async {
    await _storage.write(
      AppConstants.accessTokenKey,
      token,
    );
  }

  // Get access token
  String? getAccessToken() {
    return _storage.read(AppConstants.accessTokenKey);
  }

  // Save refresh token
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(
      AppConstants.refreshTokenKey,
      token,
    );
  }

  // Get refresh token
  String? getRefreshToken() {
    return _storage.read(AppConstants.refreshTokenKey);
  }

  // Save user email
  Future<void> saveUserEmail(String email) async {
    await _storage.write(
      AppConstants.userEmailKey,
      email,
    );
  }

  // Get user email
  String? getUserEmail() {
    return _storage.read(AppConstants.userEmailKey);
  }

  // Check authentication
  bool get isLoggedIn {
    return getAccessToken() != null &&
        getAccessToken()!.isNotEmpty;
  }

  // Clear authentication data
  Future<void> clearStorage() async {
    await _storage.remove(AppConstants.accessTokenKey);
    await _storage.remove(AppConstants.refreshTokenKey);
    await _storage.remove(AppConstants.userEmailKey);
  }
}