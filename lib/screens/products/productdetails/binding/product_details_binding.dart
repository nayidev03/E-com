import 'package:get/get.dart';
import '../controller/product_details_controller.dart';

class ProductDetailsBinding extends Bindings{

  /*
  ProductDetailsController cannot be created without a productId.
Get.lazyPut just calls the function you provide; it cannot magically supply productId.

that's why niche vadu
   */

  final int productId;
  ProductDetailsBinding(this.productId);

  @override
  void dependencies() {
    Get.lazyPut<ProductDetailsController>(
          () => ProductDetailsController(productId),
    );
  }

}
