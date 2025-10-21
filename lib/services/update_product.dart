import 'package:e_commerce_app_ar/helper/api.dart';
import 'package:e_commerce_app_ar/models/product_model.dart';

class UpdateProductservice {
  Future<ProductModel> updateProduct({
    required String title,
    required double price,
    required String description,
    required String image,
    required String category,
    required int id,
  }) async {
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        'title': title,
        'price': price,
        'description': description,
        'image': image,
        'category': category,
      },
    );
    return ProductModel.fromJson(data);
  }
}
