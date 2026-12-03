import 'package:get/get.dart';

import '../data/models/login_request.dart';
import '../data/models/register_request.dart';
import '../repositories/auth_repository.dart';
import '../data/models/auth_response.dart';

class AuthController extends GetxController {
  final AuthRepository repository;

  AuthController({required this.repository});

  final isLoading = false.obs;
  final isAuthenticated = false.obs;
  final errorMessage = ''.obs;
  final currentUser = Rxn<AuthUser>();

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await repository.login(
        LoginRequest(
          email: email.trim(),
          password: password,
        ),
      );

      currentUser.value = result.user;
      isAuthenticated.value = true;

      return true;
    } catch (error) {
      errorMessage.value = error.toString().replaceFirst(
        'Exception: ',
        '',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      await repository.register(
        RegisterRequest(
          fullName: fullName.trim(),
          email: email.trim(),
          password: password,
        ),
      );

      return true;
    } catch (error) {
      errorMessage.value = error.toString().replaceFirst(
        'Exception: ',
        '',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await repository.logout();

    currentUser.value = null;
    isAuthenticated.value = false;
  }
}