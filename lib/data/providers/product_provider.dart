import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';

class ProductProvider {
  final Dio dio;

  ProductProvider({required this.dio});

  Future<List<dynamic>> getProducts() async {
    final response = await dio.get(AppConstants.productsEndpoint);
    return response.data as List<dynamic>;
  }

  Future<dynamic> getProduct(int id) async {
    final response = await dio.get(
      '${AppConstants.productsEndpoint}/$id',
    );
    return response.data;
  }

  Future<dynamic> createProduct(Map<String, dynamic> data) async {
    final response = await dio.post(
      AppConstants.productsEndpoint,
      data: data,
    );
    return response.data;
  }

  Future<dynamic> updateProduct(
    int id,
    Map<String, dynamic> data,
  ) async {
    final response = await dio.put(
      '${AppConstants.productsEndpoint}/$id',
      data: data,
    );
    return response.data;
  }

  Future<void> deleteProduct(int id) async {
    await dio.delete('${AppConstants.productsEndpoint}/$id');
  }
}