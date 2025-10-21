import 'package:e_commerce_app_ar/helper/api.dart';

// in this classs service we call api by using hhtp get as same, to fetch data from the link,
// and as you can see in the link the categories data is more simple than all products service
// so we make a list called (data) as we did , then after decode the json data we return it  to our list (data)

class AllCategoriesService {
  Future<List<dynamic>> getAllCategories() async {
    List<dynamic> data =
        await Api().get(url: 'https://fakestoreapi.com/products/categories');

    return data;
  }
}
