// import 'package:ecommerce_app/screens/products/products_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'controller/first_screen_controller.dart';
//
// class FirstScreen extends StatefulWidget {
//   static const routeName = "/FirstScreen";
//
//   const FirstScreen({super.key});
//
//   @override
//   State<FirstScreen> createState() => _FirstScreenState();
// }
//
// class _FirstScreenState extends State<FirstScreen> {
//
//   // final FirstScreenController firstScreenController = Get.put(FirstScreenController());
//
// final FirstScreenController firstScreenController = Get.find<FirstScreenController>();
//
//   @override
//   void initState() {
//     super.initState();
//     // fetch profile on load
//     firstScreenController.getUserProfile();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false, // removes the default back arrow
//         title: const Text("User Info"),
//         // actions: [
//         //   IconButton(
//         //     onPressed: firstScreenController.logout,
//         //     icon: const Icon(Icons.logout),
//         //   ),
//         // ],
//         actions: [
//           PopupMenuButton<String>(
//             onSelected: (value) {
//               // handle menu click here
//               if (value == "Connect Us") {
//                 print("Connect Us clicked");
//               } else if (value == "logout") {
//                 firstScreenController.logout();
//               }
//             },
//             itemBuilder: (context) => [
//               const PopupMenuItem(
//                 value: "settings",
//                 child: Text("Connect Us"),
//               ),
//               const PopupMenuItem(
//                 value: "logout",
//                 child: Text("Logout"),
//               ),
//             ],
//           ),
//         ],
//       ),
//
//
//       body: Obx(() {
//         if (firstScreenController.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (firstScreenController.userData == null) {
//           return const Center(child: Text("No user data found"));
//         }
//
//         final user = firstScreenController.userData!;
//
//         return Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircleAvatar(
//                 radius: 40,
//                 backgroundImage: NetworkImage(user.image ?? ""),
//               ),
//               const SizedBox(height: 10),
//               Text("Username: ${user.username ?? ""}"),
//               Text("Email: ${user.email ?? ""}"),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   Get.toNamed(ProductsScreen.routeName);
//                 },
//                 child: const Text("View Products"),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }












import 'package:ecommerce_app/screens/products/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/first_screen_controller.dart';

class FirstScreen extends StatefulWidget {
  static const routeName = "/FirstScreen";

  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final FirstScreenController firstScreenController =
  Get.find<FirstScreenController>();

  @override
  void initState() {
    super.initState();
    firstScreenController.getUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (firstScreenController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (firstScreenController.userData == null) {
          return const Center(child: Text("No user data found"));
        }

        final user = firstScreenController.userData!;

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200,
              floating: false,
              pinned: true,
              backgroundColor: Colors.deepPurple,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.deepPurple, Colors.purpleAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(user.image ?? ""),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${user.firstName ?? ""} ${user.lastName ?? ""}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  onPressed: () {
                    firstScreenController.logout();
                  },
                ),
              ],
            ),

            // Profile summary card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          "${user.firstName ?? ""} ${user.lastName ?? ""}",
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          user.email ?? "",
                          style: TextStyle(
                              fontSize: 14, color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(user.role ?? "User"),
                          backgroundColor: Colors.deepPurple.shade50,
                          labelStyle:
                          const TextStyle(color: Colors.deepPurple),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Details grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                // 🔥 Increased height so Column fits
                childAspectRatio: 1.2,
                children: [
                  _buildInfoCard(Icons.cake, "Age", "${user.age ?? "-"}"),
                  _buildInfoCard(Icons.person, "Gender", user.gender ?? "-"),
                  _buildInfoCard(Icons.phone, "Phone", user.phone ?? "-"),
                  _buildInfoCard(
                      Icons.school, "University", user.university ?? "-"),
                ],
              ),
            ),

            // Action buttons
            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        backgroundColor: Colors.deepPurple,
                      ),
                      onPressed: () {
                        Get.toNamed(ProductsScreen.routeName);
                      },
                      icon: const Icon(Icons.shopping_bag , color: Colors.white,),
                      label: const Text("View Products" , style: TextStyle(color: Colors.white),),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        firstScreenController.logout();
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text("Logout"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.deepPurple, size: 28),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Flexible(
              child: Text(value,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}

