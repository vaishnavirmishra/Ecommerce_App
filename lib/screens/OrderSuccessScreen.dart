import 'package:flutter/material.dart';
class Ordersuccessscreen extends StatelessWidget {
  const Ordersuccessscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Success"),),
      body: const Center(
        child: Text("🎉 Order Placed Successfull!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
      ),
    );
  }
}
