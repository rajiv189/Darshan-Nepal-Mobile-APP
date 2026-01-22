// ignore_for_file: unused_import, duplicate_import

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/screens/forget_password/resetpassword.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

//import 'manual_reset_password_screen.dart'; // <- you'll create this screen next

class ForgotPasswordRequestScreen extends StatefulWidget {
  const ForgotPasswordRequestScreen({super.key});

  @override
  State<ForgotPasswordRequestScreen> createState() =>
      _ForgotPasswordRequestScreenState();
}

class _ForgotPasswordRequestScreenState
    extends State<ForgotPasswordRequestScreen> {
  final emailController = TextEditingController();
  bool loading = false;

  Future<void> sendResetRequest() async {
    setState(() => loading = true);

    final response = await http.post(
      Uri.parse('http://192.168.18.12:8000/auth/users/reset_password/'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'email': emailController.text.trim()},
    );

    setState(() => loading = false);

    if (response.statusCode == 204) {
      Get.defaultDialog(
        title: "Email Sent",
        middleText:
            "A reset link has been sent to your email.\nOpen the message, copy the UID and Token, and tap the button below to reset your password.",
        confirm: ElevatedButton(
          onPressed: () {
            Get.back(); // close dialog
            Get.to(() => const ManualResetPasswordScreen());
          },
          child: const Text("Go to Reset Password"),
        ),
      );
    } else {
      Get.snackbar("Error", "Failed to send reset link.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D6EFD),
        title: const Text("Forgot Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Enter your email to receive a password reset link.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: loading ? null : sendResetRequest,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Send Reset Link"),
            ),
          ],
        ),
      ),
    );
  }
}
