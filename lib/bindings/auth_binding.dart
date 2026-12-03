import 'package:get/get.dart';

import '../core/network/dio_client.dart';
import '../core/storage/token_storage_service.dart';
import '../repositories/auth_repository.dart';
import '../repositories/product_repository.dart';
import '../data/providers/product_provider.dart';
import '../controllers/auth_controller.dart';
import '../controllers/product_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<TokenStorageService>()) {
      Get.put(TokenStorageService(), permanent: true);
    }

    if (!Get.isRegistered<DioClient>()) {
      Get.put(
        DioClient(storage: Get.find<TokenStorageService>()),
        permanent: true,
      );
    }

    if (!Get.isRegistered<AuthRepository>()) {
      Get.lazyPut<AuthRepository>(
        () => AuthRepository(
          dio: Get.find<DioClient>().dio,
          storage: Get.find<TokenStorageService>(),
        ),
        fenix: true,
      );
    }

    if (!Get.isRegistered<AuthController>()) {
      Get.lazyPut<AuthController>(
        () => AuthController(
          repository: Get.find<AuthRepository>(),
        ),
        fenix: true,
      );
    }

    if (!Get.isRegistered<ProductRepository>()) {
      Get.lazyPut<ProductRepository>(
        () => ProductRepository(
          provider: ProductProvider(
            dio: Get.find<DioClient>().dio,
          ),
        ),
        fenix: true,
      );
    }

    if (!Get.isRegistered<ProductController>()) {
      Get.lazyPut<ProductController>(
        () => ProductController(
          repository: Get.find<ProductRepository>(),
        ),
        fenix: true,
      );
    }
  }
}