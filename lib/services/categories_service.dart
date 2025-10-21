import 'package:e_commerce_app_ar/helper/api.dart';
import 'package:e_commerce_app_ar/models/product_model.dart';

class CategoriesService {
  Future<List<ProductModel>> getCategoriesProducts(
      {required String categoryName}) async {
    // notice: here if you have a path variable like the api link( /:category_name) like that,
    // its error if you put it like that,
    // you should recive it in function parameter and when you recieve it after http request,
    // then it will get it by using /$categoryName as you did with url.

    List<dynamic> data = await Api()
        .get(url: 'https://fakestoreapi.com/products/category/$categoryName');

    List<ProductModel> productsList = [];

    for (int i = 0; i < data.length; i++) {
      productsList.add(
        ProductModel.fromJson(
          data[i],
        ),
      );
    }
    return productsList;
  }
}
