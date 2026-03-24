import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 Firebase auth

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  final emailController = TextEditingController(); // 🔥 email input
  bool isLoading = false; // 🔥 loader

  // 🔥 RESET PASSWORD FUNCTION
  void resetPassword() async {

    String email = emailController.text.trim(); // 🔥 clean email

    if (email.isEmpty) {
      // 🔥 empty check
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter your email ❌")),
      );
      return;
    }

    setState(() {
      isLoading = true; // 🔥 loader start
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email, // 🔥 email par reset link bhejta hai
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Reset link sent to email ✅")),
      );

      Navigator.pop(context); // 🔥 back to login

    } on FirebaseAuthException catch (e) {
      // 🔥 error handle
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Error")),
      );
    } finally {
      setState(() {
        isLoading = false; // 🔥 loader stop
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 🔥 clean UI

      appBar: AppBar(
        title: const Text("Forgot Password"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 30),

            /// 🔹 EMAIL FIELD
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Enter your email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 RESET BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : resetPassword, // 🔥 disable while loading
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Send Reset Link"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}