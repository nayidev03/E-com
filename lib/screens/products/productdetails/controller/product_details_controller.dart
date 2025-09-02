import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../network/api_service.dart';
import '../model/product_details_model.dart';

class ProductDetailsController extends GetxController {

  ///images
  var currentImageIndex = 0.obs;
  final pageController = PageController();           ///Control which page is currently visible. Listen for page changes.

  ///for getting details of particular product on this id
  final int productId;
  ProductDetailsController(this.productId);


  var dio = Dio();

  var isLoading = true.obs;

  // var product = {}.obs;

  var product = Rxn<Products>();   ///Since you’re fetching a single product by ID (/products/{id}), you don’t need a list.  ///// Rxn allows null until data arrives

  @override
  void onInit() {
    super.onInit();
    getProductsDetails();  // fetch product using that id
  }

  Future<void> getProductsDetails() async {
    try {
      var response = await dio.get("${ApiServices.getProduct}/$productId");

      final modelIs = Products.fromJson(response.data);
      product.value = modelIs;   // store single product      // product.value = response.data;    ///all data from response go to product

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
