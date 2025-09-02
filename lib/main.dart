import 'package:ecommerce_app/routs/routs.dart';
import 'package:ecommerce_app/screens/userprofile/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/authentication/login_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();   /// We ensure Flutter is initialized. , We ensure Flutter is initialized.

  // Check login status
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));       ///This launches your Flutter app and gives MyApp the isLoggedIn value so it can decide which screen to show first.
}


class MyApp extends StatelessWidget {

  final bool isLoggedIn;
  const MyApp({super.key, required  this.isLoggedIn});

  @override                                               /// This widget is the root of your application.
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      getPages: MyRoutes.routes,
     // initialRoute: LoginScreen.routeName,
      initialRoute: isLoggedIn ? FirstScreen.routeName : LoginScreen.routeName,
      // home: LerningScreen(),
    );
  }
}








/*
-> Why ensureInitialized()? It boots Flutter’s engine/binding before you use any plugins/platform channels (like SharedPreferences).
Without this, you can hit “called before binding initialized” errors.
 */























// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'built/authentication/lodin_screen.dart';
// import 'built/view/user_info.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// /// Root App
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   Future<String?> _getSavedToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString("accessToken");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'E-Commerce App',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: FutureBuilder<String?>(
//         future: _getSavedToken(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Scaffold(body: Center(child: CircularProgressIndicator()));
//           }
//           if (snapshot.hasData && snapshot.data != null) {
//             return UserInfoScreen(token: snapshot.data!);
//           }
//           return const LoginScreen();
//         },
//       ),
//     );
//   }
// }

