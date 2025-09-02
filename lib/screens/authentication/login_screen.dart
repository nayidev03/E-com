import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/color_property.dart';
import 'controller/login_controller.dart';
import 'login_customtextfield.dart';

class LoginScreen extends StatefulWidget {

  static const routeName = "/LoginScreen";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {

   // LoginController loginController = Get.put(LoginController());

  LoginController loginController = Get.find<LoginController>();

  @override
  void initState() {
    loginController.checkLoginStatus();  /// Check if user is already logged in
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen "), centerTitle: true, backgroundColor: blue,),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                CircleAvatar(child: Icon(Icons.account_circle , size: 50,),radius: 30,),

                SizedBox(height: 15,),

                // TextField(
                //   controller: loginController.userNameController,
                //   decoration: InputDecoration(
                //     hintText: "Enter Your User Name",
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(15),
                //     )
                //   ),
                // ),
                CustomTextField(controller: loginController.userNameController , hintText: "Enter Your User Name",),

                SizedBox(height: 15,),

                // TextField(
                //   controller: loginController.passwordController,
                //   decoration: InputDecoration(
                //     hintText: "Enter Your Password",
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(15),
                //     )
                // ),
                // ),
                CustomTextField(controller: loginController.passwordController, hintText: "Enter Your Password",),

                SizedBox(height: 15,),

                ElevatedButton(onPressed: (){
                  loginController.loginUser();
                } , child: Text("Login"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}


//emilys
//emilyspass
