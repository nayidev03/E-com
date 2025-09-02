import 'package:ecommerce_app/screens/products/productdetails/product_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/products_screen_controller.dart';

class ProductsScreen extends StatefulWidget {

  static const routeName = "/ProductsScreen";

  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {

  // ProductController productController = Get.put(ProductController());

  ProductController productController = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // actions: [IconButton(onPressed: () {Get.toNamed(LoginScreen.routeName);},icon: const Icon(Icons.logout),),],

        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "price_low_high") {
                productController.sortProducts("price", "asc");
              } else if (value == "price_high_low") {
                productController.sortProducts("price", "desc");
              } else if (value == "title") {
                productController.sortProducts("title", "asc");
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "price_low_high",
                child: Text("Sort by Price: Low to High"),
              ),
              const PopupMenuItem(
                value: "price_high_low",
                child: Text("Sort by Price: High to Low"),
              ),
              const PopupMenuItem(
                value: "title",
                child: Text("Sort by Title (A-Z)"),
              ),
            ],
          ),


        ],
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: productController.searchController, // from your controller
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                productController.searchProducts(value); // API call
              },
            ),
          ),


          Expanded(
            child: Obx(() {
//
              if(productController.isLoading.value && productController.products.isEmpty){
                return const Center(child: CircularProgressIndicator());
              }

              if(productController.products.isEmpty){
                return const Center(child: Text("No Products Found"));
              }

              return  ListView.builder(

                controller: productController.scrollController,

                  itemCount: productController.products.length+1 ,                //itemCount: filteredProducts.length,   //for search


                  itemBuilder: (context , index){

                    if(index < productController.products.length ){

                      final item = productController.products[index];             //final item = filteredProducts[index];  //fo search

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),

                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.thumbnail!,  ///bcz model  // item["thumbnail"],
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),

                          title: Text(
                            item.title!,      // item["title"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          subtitle: Text(
                            "\$${item.price}",   //  "\$${item["price"]}",
                            style: TextStyle(
                              color: Colors.green.shade700,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            Get.toNamed(
                              ProductDetailsPage.routeName,
                              parameters: {"id": item.id.toString()},         ///pass product id , item.id comes from API response.
                            );
                            /*
                           //productId main reason
                           You tap on product with id = 5.
                           Get.to() opens ProductDetailScreen(productId: 5).
                           Inside ProductDetailScreen, you use that productId to call API:
                           */
                          },
                        ),
                      );
                    }else{
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: productController.hasMoreValue.value ? CircularProgressIndicator() : Text(" OOPS?? \n No More Data"),
                        ),
                      );
                    }

                  });
            }),
          ),
        ],
      )
    );
  }
}




//  return Card(
//    child: ListTile(
//     leading: Image.network(item["thumbnail"], width: 50, height: 50, fit: BoxFit.cover),
//    title: Text(item["title"]),
//     subtitle: Text("\$${item["price"]}"),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//        onTap: () {
//         Get.toNamed(ProductDetailsPage.routeName);
//         },
//    ),
// );

