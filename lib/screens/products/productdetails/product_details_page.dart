import 'package:ecommerce_app/constants/color_property.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/product_details_controller.dart';

class ProductDetailsPage extends StatefulWidget {

  static const routeName = "/ProductDetailsPage";

  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {

  final productDetailsController = Get.find<ProductDetailsController>();

  @override
  Widget build(BuildContext context) {

    return Obx(() {

      final product = productDetailsController.product.value;   ///. access mate

      if (product == null) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }


      final images = product.images ?? [];                       // final images = (product["images"] as List<dynamic>);
      final reviews = product.reviews ?? [];                      // final reviews = (product["reviews"] as List<dynamic>);


      return Scaffold(
        appBar: AppBar(
          // title: Text(product["title"] ?? "Product"),
          title: Text(product.title ?? "Product"),
          centerTitle: true,
          backgroundColor: teal,
        ),

        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Product Images
                // SizedBox(
                //   height: 300,
                //   child: PageView.builder(
                //     itemCount: images.length,
                //     itemBuilder: (context, index) {
                //       return ClipRRect(
                //         borderRadius: BorderRadius.circular(12),
                //         child: Image.network(images[index], fit: BoxFit.cover),
                //       );
                //     },
                //   ),
                // ),
                /// Product Images with navigation arrows
                SizedBox(
                  height: 300,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PageView.builder(

                        controller: productDetailsController.pageController,

                        itemCount: product.images?.length ?? 0,

                        onPageChanged: (index) {
                          productDetailsController.currentImageIndex.value = index;
                        },

                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              product.images![index],
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),

                      /// Left Arrow
                      Positioned(
                        left: 8,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                          onPressed: () {
                            if (productDetailsController.currentImageIndex.value > 0) {
                              productDetailsController.pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),

                      /// Right Arrow
                      Positioned(
                        right: 8,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_forward_ios, color: Colors.black),
                          onPressed: () {
                            if (productDetailsController.currentImageIndex.value <                             ///Is the current image index less than the last index
                                (product.images!.length - 1)) {
                              productDetailsController.pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Title & Description
                Text(
                  product.title!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.description ?? "",
                 // product["description"],
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),

                const SizedBox(height: 20),

                /// Price and Rating
                Card(
                  color: Colors.deepPurple.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                       Column(
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           Text(
                             "\$${product.price!}",
                             // "\$${product["price"]}",
                             style: const TextStyle(
                               fontSize: 22,
                               fontWeight: FontWeight.bold,
                               color: Colors.green,
                             ),
                           ),
                           const SizedBox(height: 8),
                           Text("Brand: ${product.brand ?? ""}"),
                           Text("Category: ${product.category ?? ""}"),
                           Text("Stock: ${product.stock ?? ""}"),
                           Text("Rating: ⭐ ${product.rating ?? ""}"),
                         ],
                       )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Extra Info
                const Text(
                  "Product Information",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(), //line
                Text("Warranty: ${product.warrantyInformation ?? ""}"),
                Text("Return Policy: ${product.returnPolicy ?? ""}"),
                Text("Shipping: ${product.shippingInformation ?? ""}"),
                Text("Availability: ${product.availabilityStatus ?? ""}"),
                Text("Minimum Order: ${product.minimumOrderQuantity ?? ""} pcs"),


                const SizedBox(height: 20),

                /// Reviews
                const Text(
                  "Customer Reviews",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(),
                if (reviews.isEmpty)
                  const Text("No reviews yet")
                else
                  Column(
                    children: reviews
                        .map((review) => Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurple.shade200,
                          child: Text(
                           // review["reviewerName"][0],
                              review.reviewerName?[0] ?? "?",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(review.reviewerName ?? ""),
                        subtitle: Text(review.comment ?? ""),
                        trailing: Text("⭐ ${review.rating}"),
                      ),
                    ))
                        .toList(),
                  ),

                const SizedBox(height: 20),

                /// SKU + Barcode + QR Code
                const Text(
                  "Product Codes",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(),
                Text("SKU: ${product.sku ?? "N/A"}"),
                Text("Barcode: ${product.meta?.barcode ?? "N/A"}"),
                const SizedBox(height: 10),
                Center(
                  child: product.meta?.qrCode != null
                      ? Image.network(product.meta!.qrCode!, height: 100)
                      : const Text("QR Code not available"),
                ),


                const SizedBox(height: 40),
                /// Add to Cart Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: teal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text(
                      "Add to Cart",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      );
    });
  }
}







/*
Every StatefulWidget has two parts:
ProductDetailsPage (the widget) → contains your property productIde
_ProductDetailsPageState (the state) → contains logic, build method, lifecycle
To access values of the widget (productIde) inside the state, Flutter gives you a reference called widget.
 */

