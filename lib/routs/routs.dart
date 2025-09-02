import 'package:get/get.dart';
import '../screens/authentication/binding/login_binding.dart';
import '../screens/authentication/login_screen.dart';
import '../screens/products/binding/product_screen_binding.dart';
import '../screens/products/productdetails/controller/product_details_controller.dart';
import '../screens/products/productdetails/product_details_page.dart';
import '../screens/products/products_screen.dart';
import '../screens/userprofile/binding/first_screen_binding.dart';
import '../screens/userprofile/first_screen.dart';

class MyRoutes {

  static final routes = [

    GetPage(
      name: LoginScreen.routeName,
      page: () => const LoginScreen(),
      binding: LoginScreenBinding(),
    ),

    GetPage(
        name: FirstScreen.routeName,
        page: () => const FirstScreen(),
        binding: FirstScreenBinding(),
    ),


    GetPage(
        name: ProductsScreen.routeName,
        page: () => ProductsScreen(),    ///its mutable that's why don't add const
        binding: ProductsScreenBinding(),
    ),

    GetPage(
      name: ProductDetailsPage.routeName,
      page: () => const ProductDetailsPage(),
      binding: BindingsBuilder(() {
        final id = int.tryParse(Get.parameters['id'] ?? '0') ?? 0;           ///fetches passed id
        Get.put(ProductDetailsController(id));                               ///value passed to constructor of ProductDetailsController.
      }),
    ),

  ];

}
