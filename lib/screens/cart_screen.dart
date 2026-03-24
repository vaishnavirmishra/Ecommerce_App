import 'package:flutter/material.dart';
import '../data/app_data.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // 🌙 Dark/Light support
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Colors.black12,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🖼 IMAGE
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,

                /// 🔄 LOADING
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },

                /// ❌ ERROR FIX
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.white, // only image area white
                    child: const Center(
                      child: Icon(Icons.broken_image, size: 50),
                    ),
                  );
                },
              ),
            ),
          ),

          /// 📦 DETAILS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🏷 NAME
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                /// 💰 PRICE
                Text(
                  "₹ $price",
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          /// ❤️ + 🛒 BUTTON ROW
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [

                /// ❤️ Wishlist icon
                IconButton(
                  onPressed: () {
                    // optional wishlist logic
                  },
                  icon: const Icon(Icons.favorite_border, color: Colors.red),
                ),

                const Spacer(),

                /// 🛒 Add Button
                ElevatedButton(
                  onPressed: () {
                    cartItems.add({
                      "name": name,
                      "price": price,
                      "image": image,
                    });

                    onAdd(); // 🔥 refresh cart count

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Added to cart 🛒"),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                  ),

                  child: const Text("Add"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}