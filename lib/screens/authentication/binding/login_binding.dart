import 'package:get/get.dart';
import '../controller/login_controller.dart';

class LoginScreenBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
  }
}






/*

When Binding and route is set
like:-
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}

,

GetPage(
  name: '/login',
  page: () => LoginScreen(),
  binding: LoginBinding(),
);



---->Now, when you navigate to /login, GetX automatically creates LoginController and injects it.

----> Get.lazyPut ->  create only when needed

It tells GetX:
👉 "Only create this controller when it’s first needed, not right now."
Saves memory and speeds up startup.


-----> Get.find ->  This is how you retrieve the controller (or service) that you registered with GetX.

 */