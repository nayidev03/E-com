import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../network/api_service.dart';
import '../model/products_screen_model.dart';

class ProductController extends GetxController {


  //Scrolling scontroller
  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    getProduct();

    scrollController.addListener(() {
      if(scrollController.position.pixels == scrollController.position.maxScrollExtent){ getProduct(); }
    });

  }
  //

  //search controller
  TextEditingController searchController = TextEditingController();


  RxBool hasMoreValue = true.obs;
  RxInt skip = 0 .obs;


  RxBool isLoading = false.obs;


  RxList<Products> products = <Products>[].obs;   //Use your model type, not `[]`   ,  // var products = [].obs; // <-- make it reactive dont use list use var




  final dio = Dio();



  Future<void> getProduct() async {

    const limit = 194;

    if(!hasMoreValue.value || isLoading.value) return;

    try {

      isLoading.value = true;

      var response = await dio.get("${ApiServices.getProduct}?limit=$limit&skip=");

      final productModel = ProductScreenModel.fromJson(response.data);           /// Convert API response into ProductScreenModel
      products.addAll(productModel.products ?? []);                             /// Update observable list with parsed model  -> // products.value = productModel.products ?? [];


      //products.value = response.data["products"];  // update reactive list normal without model

if(productModel.products?.length ==  limit){
  hasMoreValue.value = false;
}

    isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "Failed to fetch products");
    }
  }



  // 🔹 Search from API
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      products.clear();                         ///Clears the existing products list → products.clear()
      getProduct();                             /// fallback load default list
      return;
    }

    try {
      isLoading.value = true;

      var response = await dio.get("${ApiServices.getProduct}/search?q=$query");
      final productModel = ProductScreenModel.fromJson(response.data);

      products.value = productModel.products ?? [];

    } catch (e) {
      Get.snackbar("Error", "Search failed");
    } finally {
      isLoading.value = false;
    }
  }


  // 🔹 Sort from API
  Future<void> sortProducts(String field, String order) async {
    try {
      isLoading.value = true;

      var response = await dio.get("${ApiServices.getProduct}?sortBy=$field&order=$order");
      final productModel = ProductScreenModel.fromJson(response.data);

      products.value = productModel.products ?? [];
    } catch (e) {
      Get.snackbar("Error", "Sort failed");
    } finally {
      isLoading.value = false;
    }
  }



}

















/*
-> pixels → The current scroll offset in logical pixels. how far the user has scrolled from the top.
-> maxScrollExtent → The maximum scroll offset available. It’s the value of pixels when you’ve reached the very bottom of the scrollable content.
-> 🔹 scrollController itself
A ScrollController object is like a remote that controls/monitors scrolling.
But it doesn’t directly store things like .pixels or .maxScrollExtent.
🔹 .position
The position property gives you the current ScrollPosition object that the controller is attached to.
ScrollPosition holds details about the current scroll state, such as:
.pixels → current offset
.maxScrollExtent → maximum scroll offset
.minScrollExtent → usually 0 (top)
.viewportDimension → height/width of the visible area
So .position is like saying:
“Hey controller, give me the current scrolling status (position) of the widget you’re attached to.”
 */




//
// // 🔹 Sort by price
// void sortProductsByPrice({required bool ascending}) {
//   products.sort((a, b) {
//     // double priceA = (a["price"]).toDouble();
//     // double priceB = (b["price"]).toDouble();
//     double priceA = (a.price)!.toDouble();
//     double priceB = (b.price)!.toDouble();
//     return ascending ? priceA.compareTo(priceB) : priceB.compareTo(priceA);
//   });
//   products.refresh(); // important for UI update
// }
//
//ui
//Filter products by search query main code for filter
//     var filteredProducts = productController.products.where((product) {
//       // final title = product["title"].toString().toLowerCase();
//       final title = product.title.toString().toLowerCase();
//       final query = productController.searchQuery.value.toLowerCase();
//       return title.contains(query);
//     }).toList();



//
// // 🔹 Sort by title
// void sortProductsByTitle() {
//   products.sort((a, b) {
//     return a.title.toString().compareTo(b.title.toString());
//   });
//   products.refresh();  //“Hey, list values changed, rebuild the UI!”
// }







