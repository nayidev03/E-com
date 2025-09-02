import 'package:get/get.dart';

import '../controller/products_screen_controller.dart';

class ProductsScreenBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ProductController());
  }

}