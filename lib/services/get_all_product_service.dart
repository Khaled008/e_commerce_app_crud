import 'package:e_commerce_app_ar/helper/api.dart';
import 'package:e_commerce_app_ar/models/product_model.dart';

class AllProductService {
  // we created a method of type list
  // coz the return will be a list of products from api
  // then we should make http request to recive it

  // here we make a request with http.get and use uri.parse to convert url to a uri object ,
  // coz we cant access url directly
  // then we store it in response object
  // then we make a decode(jsonDecode) to this reponse body and we know that response body will be a list
  // so we store it in a list ( the name of it data)
  // then we loop on this list
  // every time we get the value inside this list(data) and decode it
  // and store it in a productlist  that we created

  Future<List<ProductModel>> getAllProducts() async {
    //here is first list contains that data will come from api,
    // this data is raw data( json daat) so we store it first
    //then created a nother list empty listm that will store the data
    // after convert it from json to productmoel objects.

    List<dynamic> data =
        await Api().get(url: 'https://fakestoreapi.com/products');

    List<ProductModel> productsList = [];

    // loop on every item (i) in data (raw data from api)
    // then use fromjson method to convert it productmodel objects tha we created
    // then add every new product from api data to productsList
    // ( an emptylist that we created) with (productsList.add)

    for (int i = 0; i < data.length; i++) {
      productsList.add(
        ProductModel.fromJson(
          data[i],
        ),
      );
    }

    // here we return our productsList that contains our objects after converting from json to model objects

    return productsList;
  }
}

// here we finished first service on postman services ( all products)
