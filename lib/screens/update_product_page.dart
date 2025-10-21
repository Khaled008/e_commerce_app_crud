import 'package:e_commerce_app_ar/models/product_model.dart';
import 'package:e_commerce_app_ar/services/update_product.dart';
import 'package:e_commerce_app_ar/widgets/custom_button.dart';
import 'package:e_commerce_app_ar/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
// this page responsible for update new product
// so when you press on the card will navigate you to this page

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key});
  static String id = 'update_product_page';

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName = '';

  String? description = '';

  String? image = '';

  double? price;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;

    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Update',
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: GoogleFonts.aladin().fontFamily,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
              SizedBox(
                width: 3,
              ),
              Text(
                'Product',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: GoogleFonts.aladin().fontFamily,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // notice here we dont need validation,
              // because this is an update data
              CustomFormTextField(
                onChanged: (value) {
                  productName = value;
                },
                hintText: 'Product Name',
              ),
              SizedBox(
                height: 10,
              ),
              CustomFormTextField(
                onChanged: (value) {
                  description = value;
                },
                hintText: 'Description',
              ),
              SizedBox(
                height: 10,
              ),
              CustomFormTextField(
                onChanged: (value) {
                  // parse input string to double; if invalid, leave null
                  price = double.tryParse(value);
                },
                textInputType: TextInputType.number,
                hintText: 'Price',
              ),
              SizedBox(
                height: 10,
              ),
              CustomFormTextField(
                onChanged: (value) {
                  image = value;
                },
                hintText: 'Image',
              ),
              SizedBox(
                height: 50,
              ),
              CustomButton(
                text: 'Update',
                onTap: () async {
                  // here we will call our update service that
                  // we created to update our product when we press the button
                  isLoading = true;
                  setState(() {});
                  try {
                    await updateMethod(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Product Updated Successfully')),
                    );
                    // Tell the caller this screen succeeded so it can refresh
                    Navigator.pop(context, true);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                    );
                  }
                  isLoading = false;
                  setState(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> updateMethod(ProductModel product) async {
    await UpdateProductservice().updateProduct(
      id: (product.id is int)
          ? product.id as int
          : int.tryParse(product.id.toString()) ?? 0,
      title: productName == null || productName == ''
          ? product.title
          : productName!,
      price: price == null ? product.price : price!,
      description: description == null ? product.description : description!,
      image: image == null ? product.image : image!,
      category: product.category,
    );
  }
}
