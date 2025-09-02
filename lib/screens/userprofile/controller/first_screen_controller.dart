import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../network/api_service.dart';
import '../../authentication/login_screen.dart';
import '../model/first_screen_model.dart';

class FirstScreenController extends GetxController {

  RxBool isLoading = false.obs;
  void showLoading() => isLoading.value = true;
  void hideLoading() => isLoading.value = false;


  UserProfileModel? userData;                        ///an object of type UserProfileModel (user profile data)
  //Map<String, dynamic>? userData;     ///"Key" : "Value"


  var dio = Dio();

  /// Logout user and clear token
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("accessToken");
    await prefs.setBool("isLoggedIn", false);  //log out isLoggedin false

    // Remove all routes and go to login
    Get.offAllNamed(LoginScreen.routeName);

  }




  /// Get user profile API
  Future<void> getUserProfile() async {

    try {
      showLoading();

      // get token for verification
      final pref = await SharedPreferences.getInstance();
      final token = pref.getString("accessToken");

      if (token == null) {
        print("No token found, please login again.");
        return;
      }


      var response = await dio.get(ApiServices.getuserapi,
        options: Options(headers: {"Authorization": "Bearer $token"}),             ///The server checks if the token is valid and not expired.
      );


                 // store response in userData->  //userData = response.data;

      /// Convert JSON into UserProfileModel
      userData = UserProfileModel.fromJson(response.data);


    } catch (e) {
      print("Error fetching profile: $e");
    } finally {
      hideLoading();
    }
  }
}
