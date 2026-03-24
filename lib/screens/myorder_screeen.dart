import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
          body: Center(child: Text("Please login to view your orders")));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('orders')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          final orders = snapshot.data!.docs;

          if (orders.isEmpty) {
            return const Center(child: Text("No orders yet"));
          }

          return ListView.separated(
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final order = orders[index].data() as Map<String, dynamic>;
              final items = order['items'] as List;
              final total = order['total'];
              final status = order['payment'] == "COD" ? "Pending" : "Processing";

              return ListTile(
                leading: const Icon(Icons.shopping_bag),
                title: Text("Order #${index + 1}"),
                subtitle: Text(
                    "${items.map((e) => e['name']).join(', ')} - ₹$total"),
                trailing: Text(status),
                onTap: () {
                  // Optionally, show order details
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text("Order #${index + 1} Details"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...items.map((e) => Text(
                              "${e['name']} - ${e['price']} x ${e['quantity'] ?? 1}")),
                          const SizedBox(height: 10),
                          Text("Total: ₹$total"),
                          Text("Payment: ${order['payment']}"),
                          Text("Address: ${order['address']}"),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close"),
                        )
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}