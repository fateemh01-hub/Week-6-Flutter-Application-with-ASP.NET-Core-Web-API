import 'package:get/get.dart';

import '../bindings/auth_binding.dart';
import '../middleware/auth_guard_middleware.dart';
import '../views/auth/login_view.dart';
import '../views/auth/register_view.dart';
import '../views/categories/categories_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.categories,
      page: () => const CategoriesView(),
      binding: AuthBinding(),
      middlewares: [
        AuthGuardMiddleware(),
      ],
    ),
  ];
}