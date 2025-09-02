import 'package:ecommerce_app/constants/color_property.dart';
import 'package:ecommerce_app/screens/userprofile/first_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../network/api_service.dart';

class LoginController extends GetxController{

late TextEditingController userNameController , passwordController;

RxBool isLoading = false.obs;
void showLoading() => isLoading.value = true;
void hideLoading() => isLoading.value = false;

@override
  void onInit() {                                               ///This runs after GetX fully registers the controller.
    super.onInit();
    userNameController = TextEditingController();
    passwordController = TextEditingController();
  }

@override
void onClose() {                                               ///cleanup memory
  userNameController.dispose();
  passwordController.dispose();
  super.onClose();
}



///Api call For api

  var dio = Dio();

Future<void> loginUser() async {

  showLoading();

  try {
    final response = await dio.post(ApiServices.logipostnuserapi,
      data: {
        "username": userNameController.text.trim(),
        "password": passwordController.text.trim(),
        "expiresInMins": 30, // token expire time
      },
      options: Options(
        headers: {"Content-Type": "application/json"},                      ///Hey server, I am sending data in JSON format
      ),
    );

    if (response.statusCode == 200) {

      //token store
      final token = response.data["accessToken"];                          ///store accessToken who come from api response
      final pref = await  SharedPreferences.getInstance();
      await pref.setString("accessToken", token);
      await pref.setBool("isLoggedIn", true); // <--- save login status

      print("Acces Token is $token");

      Get.snackbar("Success", "Login Successful",
        snackPosition: SnackPosition.TOP,
        backgroundColor: greenLight,
        colorText: white,
      );


     Get.toNamed(FirstScreen.routeName);
    }
  }catch (e) {
    Get.snackbar("Error!!", "Login Failed$e",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: grey,
      colorText: white,
    );
  }finally{
    hideLoading();
  }

}


void checkLoginStatus() async {
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  if (isLoggedIn) {
    // Navigate to FirstScreen and remove LoginScreen from stack
    Get.offAllNamed(FirstScreen.routeName);

  }
}



}








/*
offAll means remove all previous screens from the navigation stack, so the user cannot go back to the login screen by pressing the back button.
✅ Full flow in action
App opens → LoginScreen is created.
initState() runs → calls checkLoginStatus().
checkLoginStatus() reads isLoggedIn from SharedPreferences.
If isLoggedIn is true → navigate to FirstScreen and skip login screen.
If isLoggedIn is false → user stays on LoginScreen.

 */


