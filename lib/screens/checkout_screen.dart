import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {

  TextEditingController addressController = TextEditingController();
  String selectedPayment = "COD";

  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  // ✅ SUCCESS
  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    print("SUCCESS: ${response.paymentId}");

    await _placeOrder();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Successful 🎉")),
    );
  }

  // ❌ ERROR
  void _handlePaymentError(PaymentFailureResponse response) {
    print("ERROR CODE: ${response.code}");
    print("ERROR MSG: ${response.message}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment Failed ❌")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("Wallet: ${response.walletName}");
  }

  // 🔥 RAZORPAY OPEN
  void _openRazorpay(double amount) {
    var options = {
      'key': 'rzp_test_SV4iMpRgiD7zz8', // ✅ tumhari real key
      'amount': (amount * 100).toInt(),
      'name': 'My Shop',
      'description': 'Order Payment',

      'prefill': {
        'contact': '9876543210',
        'email': 'test@razorpay.com',
      },

      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      print("Razorpay open error: $e");
    }
  }

  // 🔥 TOTAL CALC
  double _getTotal(List items) {
    double total = 0;

    for (var item in items) {
      String price = item['price']
          .toString()
          .replaceAll("₹", "")
          .replaceAll("Rs.", "");

      total += double.tryParse(price) ?? 0;
    }

    return total;
  }

  // 🔥 SAVE ORDER
  Future<void> _placeOrder() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cart = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .get();

    if (cart.docs.isEmpty) return;

    final items = cart.docs;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('orders')
        .add({
      "items": items.map((e) => e.data()).toList(),
      "total": _getTotal(items.map((e) => e.data()).toList()),
      "address": addressController.text,
      "payment": selectedPayment,
      "timestamp": FieldValue.serverTimestamp(),
    });

    // cart clear
    for (var doc in items) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .doc(doc.id)
          .delete();
    }
  }

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Please login")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('cart')
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final cartItems = snapshot.data!.docs;

          if (cartItems.isEmpty) {
            return const Center(child: Text("Cart empty"));
          }

          final total = _getTotal(
              cartItems.map((e) => e.data() as Map).toList());

          return Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: "Enter Address",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              RadioListTile(
                title: const Text("UPI / Card"),
                value: "ONLINE",
                groupValue: selectedPayment,
                onChanged: (val) {
                  setState(() => selectedPayment = val!);
                },
              ),

              RadioListTile(
                title: const Text("Cash on Delivery"),
                value: "COD",
                groupValue: selectedPayment,
                onChanged: (val) {
                  setState(() => selectedPayment = val!);
                },
              ),

              Text(
                "Total: ₹ $total",
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {

                  if (addressController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter address")),
                    );
                    return;
                  }

                  if (selectedPayment == "COD") {
                    await _placeOrder();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Order Placed ✅")),
                    );

                  } else {
                    _openRazorpay(total);
                  }
                },
                child: const Text("Place Order"),
              )
            ],
          );
        },
      ),
    );
  }
}