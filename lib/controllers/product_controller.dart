import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductController extends GetxController {
  final ProductRepository repository;

  ProductController({required this.repository});

  final products = <ProductModel>[].obs;
  final isLoading = false.obs;
  final isSaving = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await repository.getProducts();
      products.assignAll(result);
    } on DioException catch (e) {
      errorMessage.value =
          e.response?.data?['message']?.toString() ??
          'Unable to load products. Check your connection.';
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> saveProduct(ProductModel product) async {
    try {
      isSaving.value = true;

      if (product.id == 0) {
        await repository.createProduct(product);
      } else {
        await repository.updateProduct(product);
      }

      await fetchProducts();
      return true;
    } on DioException catch (e) {
      errorMessage.value =
          e.response?.data?['message']?.toString() ??
          'Unable to save product.';
      return false;
    } catch (e) {
      errorMessage.value = 'Unable to save product.';
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<bool> deleteProduct(int id) async {
    try {
      await repository.deleteProduct(id);
      products.removeWhere((product) => product.id == id);
      return true;
    } on DioException catch (e) {
      errorMessage.value =
          e.response?.data?['message']?.toString() ??
          'Unable to delete product.';
      return false;
    } catch (e) {
      errorMessage.value = 'Unable to delete product.';
      return false;
    }
  }
}