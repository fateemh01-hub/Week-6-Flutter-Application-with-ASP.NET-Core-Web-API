import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/storage/token_storage_service.dart';
import '../views/auth/login_view.dart';

class AuthGuardMiddleware extends GetMiddleware {
  final TokenStorageService storage = TokenStorageService();

  @override
  RouteSettings? redirect(String? route) {
    if (!storage.isLoggedIn) {
      return const RouteSettings(name: '/login');
    }

    return null;
  }
}