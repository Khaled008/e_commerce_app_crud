import 'package:e_commerce_app_ar/models/product_model.dart';
import 'package:e_commerce_app_ar/screens/update_product_page.dart';
import 'package:e_commerce_app_ar/services/get_all_product_service.dart';
import 'package:e_commerce_app_ar/widgets/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static String id = 'home_page';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<ProductModel>> _future;
  @override
  void initState() {
    super.initState();
    _future = AllProductService().getAllProducts();
  }

  void _refresh() {
    setState(() {
      _future = AllProductService().getAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'New',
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
              'collection',
              style: TextStyle(
                color: Colors.white,
                fontFamily: GoogleFonts.aladin().fontFamily,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(FontAwesomeIcons.cartPlus),
            color: Colors.black,
            iconSize: 28,
          ),
        ],
      ),

      // here we use stack to put widgets above eachothers, but notice stack make the first widget be the last on ,
      // then put the second above it so the second wedget be the first wiget.
      body: FutureBuilder<List<ProductModel>>(
        future: _future,
        builder: (context, snapshot) {
          return Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
            ),
            child: FutureBuilder<List<ProductModel>>(
              future: AllProductService().getAllProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text('No products found.'),
                  );
                }

                final products = snapshot.data!;
                return GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return CustomCard(
                      product: products[index],
                      onUpdated: _refresh,
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
