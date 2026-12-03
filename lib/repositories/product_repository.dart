import '../data/models/product_model.dart';
import '../data/providers/product_provider.dart';

class ProductRepository {
  final ProductProvider provider;

  ProductRepository({required this.provider});

  Future<List<ProductModel>> getProducts() async {
    final data = await provider.getProducts();

    return data
        .map((item) => ProductModel.fromJson(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }

  Future<void> createProduct(ProductModel product) async {
    await provider.createProduct(product.toJson());
  }

  Future<void> updateProduct(ProductModel product) async {
    await provider.updateProduct(
      product.id,
      product.toJson(),
    );
  }

  Future<void> deleteProduct(int id) async {
    await provider.deleteProduct(id);
  }
}