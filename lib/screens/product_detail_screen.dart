import 'package:flutter/material.dart';
import '../data/app_data.dart';

class ProductDetailScreen extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const ProductDetailScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),

      body: Column(
        children: [

          /// 🖼 IMAGE
          Expanded(
            child: image.startsWith("http")
                ? Image.network(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            )
                : Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// 📦 DETAILS
          Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔤 NAME
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                /// 💰 PRICE
                Text(
                  "₹ $price",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 20),

                /// ❤️ + 🛒 BUTTONS
                Row(
                  children: [

                    /// ❤️ WISHLIST
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          wishItems.add({
                            "name": name,
                            "price": price,
                            "image": image,
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Added to Wishlist ❤️"),
                            ),
                          );
                        },
                        icon: const Icon(Icons.favorite, color: Colors.red),
                        label: const Text("Wishlist"),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// 🛒 CART
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          cartItems.add({
                            "name": name,
                            "price": price,
                            "image": image,
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Added to Cart 🛒"),
                            ),
                          );
                        },
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text("Add to Cart"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}